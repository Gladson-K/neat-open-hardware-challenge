#!/usr/bin/env python3
"""Integer streaming SNN decoder: the exact arithmetic of rtl/neat_decoder.v (the bit-exact reference model).

Per 4 ms bin t with active channels c (x_t[c] = 1), saturating adds in this order:
  v[j] += W1[c][j]            for every active channel c, ascending            (saturating V_BITS two's complement)
  v[j] += Wr[k][j]            for every hidden neuron k that fired in bin t-1  (recurrent models only)
  v[j] += W1[96][j]           the bias row
  vl    = v - (v >> K1)                        (arithmetic shift = floor(v / 2^K1))
  s[j]  = vl[j] >= THETA ; v[j] = 0 if s[j] else vl[j]
  o[i]  = o[i] - (o[i] >> K2);  then o[i] += W2[j][i] for every firing neuron j, ascending, saturating after each add
  y_t   = o                                    (the circuit's output, two signed words)
Host read-out (part of the model, fixed in submission.json): v_i = a_i * y_i + b_i, in the units of the labels.
Weights: W1 int8 [97][H] (row 96 = the bias row), W2 int8 [H][2], optionally Wr int8 [H][H].
"""
from __future__ import annotations

import numpy as np

N_IN = 96
OUT_SCALE = 4096.0      # the training model's read-out is G * y / OUT_SCALE + B, in units of the normalised labels


def sat(x, m):
    return np.clip(x, -m - 1, m)


class IntSNN:
    def __init__(self, W1, W2, theta, k1, k2, v_bits=14, o_bits=16, Wr=None):
        self.n_in = W1.shape[0] - 1
        self.W1 = W1.astype(np.int64)
        self.W2 = W2.astype(np.int64)
        self.Wr = None if Wr is None else Wr.astype(np.int64)
        self.H = W1.shape[1]
        self.theta, self.k1, self.k2 = int(theta), int(k1), int(k2)
        self.v_max = 2 ** (v_bits - 1) - 1
        self.o_max = 2 ** (o_bits - 1) - 1
        self.reset()

    def reset(self):
        self.v = np.zeros(self.H, dtype=np.int64)
        self.o = np.zeros(2, dtype=np.int64)
        self.s_prev = np.zeros(self.H, dtype=bool)

    def step(self, active_channels):
        v = self.v
        for c in active_channels:                        # sequential saturating adds, as the circuit does
            v = sat(v + self.W1[c], self.v_max)
        if self.Wr is not None:
            for k in np.flatnonzero(self.s_prev):        # recurrent rows of the neurons that fired in the previous bin
                v = sat(v + self.Wr[k], self.v_max)
        v = sat(v + self.W1[self.n_in], self.v_max)      # the bias row
        vl = v - (v >> self.k1)
        s = vl >= self.theta
        self.v = np.where(s, 0, vl)
        self.s_prev = s
        o = self.o - (self.o >> self.k2)
        for j in np.flatnonzero(s):                      # one W2 row per firing neuron, as the circuit does
            o = sat(o + self.W2[j], self.o_max)
        self.o = o
        return o.copy(), int(s.sum())

    def run(self, spikes_bool: np.ndarray):
        """Run a block of bins from zero state, as the circuit does after reset. Returns the outputs (T, 2) and the
        number of hidden spikes per bin (T,)."""
        self.reset()
        T = spikes_bool.shape[0]
        Y = np.zeros((T, 2), dtype=np.int64)
        S = np.zeros(T, dtype=np.int64)
        for t in range(T):
            Y[t], S[t] = self.step(np.flatnonzero(spikes_bool[t]))
        return Y, S


def r2_neurobench(pred: np.ndarray, label: np.ndarray) -> float:
    """NeuroBench R²: mean over the two axes of 1 - SSres / (N * var_pop(label)), computed in float64."""
    pred = np.asarray(pred, dtype=np.float64)
    label = np.asarray(label, dtype=np.float64)
    r = []
    for i in range(2):
        ss = np.sum((label[:, i] - pred[:, i]) ** 2)
        r.append(1.0 - ss / (label[:, i].var() * len(label)))
    return float(np.mean(r))


def affine_from_model(m) -> dict:
    """Read-out constants per axis from a model_int.npz: v = a * y + b in the units of the labels."""
    G, B, mu, sd = m["G"].astype(float), m["B"].astype(float), m["vel_mean"].astype(float), m["vel_std"].astype(float)
    a = G * sd / OUT_SCALE
    b = B * sd + mu
    return {"x": [float(a[0]), float(b[0])], "y": [float(a[1]), float(b[1])]}
