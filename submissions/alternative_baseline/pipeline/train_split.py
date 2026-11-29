#!/usr/bin/env python3
"""Train the alternative baseline: a recurrent hidden layer with its input layer split between sessions and circuit.

The input weights of the first NS neurons are trained per session (they go to the SRAM block); the input weights of the
other H - NS neurons and the recurrent weights Wr are shared by the sessions and trained on their training blocks
jointly (hardwired); the bias row, the output weights W2 and the affine read-out are per session (latches, host).

Training is quantisation-exact: the forward pass is the integer arithmetic of the circuit (pipeline/snn_int.py) at
wide state widths where nothing saturates (--v_bits 20, --o_bits 24), with straight-through rounding and floor and a
fast-sigmoid surrogate for the spike (pipeline/qat.py). After training, the integer model at the training widths must
reproduce the torch model exactly (a cross-check on validation bins); the circuit's accuracy is that of the integer
model at the circuit widths. Every step draws batch // n_sessions chunks of L bins from the training block of each
session; the shipped weights are those of the step with the best mean validation R².

Usage: train_split.py --data <dir> --out <dir> [--sessions s1 s2 s3] [--H 96] [--ns 80] [--seed 1]
                      [--circuit_v_bits 14 --circuit_o_bits 16] [--deterministic] [--cpu] [--score_test]
It prints the validation R² of the circuit; --score_test adds the R² on the test block.
Writes <out>/<session>/model_int.npz (the session's full W1 with its bias row as row 96, W2, Wr, NS, the read-out
constants and the widths) and <out>/train.json (arguments, history, results).
"""
from __future__ import annotations

import argparse
import json
import os
import sys
import time
from pathlib import Path

import numpy as np
import torch
import torch.nn as nn

sys.path.insert(0, str(Path(__file__).resolve().parent))
from qat import FloorSTE, RoundSTE, SpikeFn, contiguous  # noqa: E402
from snn_int import N_IN, OUT_SCALE, IntSNN, r2_neurobench  # noqa: E402

SESSIONS = ["indy_20160622_01", "indy_20160630_01", "indy_20170131_02"]


class SplitQSNN(nn.Module):
    """Per-session input weights of NS neurons; shared input weights of the others and shared Wr; per-session bias row,
    W2 and read-out (G, B)."""

    def __init__(self, a, n_sessions, n_in=N_IN):
        super().__init__()
        self.a = a
        self.v_max = 2 ** (a.v_bits - 1) - 1
        self.o_max = 2 ** (a.o_bits - 1) - 1
        self.wmax = 2 ** (a.wbits - 1) - 1
        self.w1 = nn.Parameter(torch.randn(n_sessions, n_in, a.ns) * a.w_init)        # per session (SRAM)
        self.w1_shared = nn.Parameter(torch.randn(n_in, a.H - a.ns) * a.w_init)       # shared (hardwired)
        self.bias1 = nn.Parameter(torch.zeros(n_sessions, a.H))                      # per-session bias row (latches)
        self.wr = nn.Parameter(torch.randn(a.H, a.H) * a.w_init)                     # shared recurrent weights
        self.w2 = nn.Parameter(torch.randn(n_sessions, a.H, 2) * a.w_init)           # per-session output weights
        self.g = nn.Parameter(torch.ones(n_sessions, 2))                             # per-session read-out gain
        self.b = nn.Parameter(torch.zeros(n_sessions, 2))                            # and offset (host side)
        self.drop = nn.Dropout(a.drop) if a.drop > 0 else nn.Identity()

    def q(self, w):
        return RoundSTE.apply(w.clamp(-self.wmax, self.wmax))

    def lif(self, v, drive):
        v = (v + self.drop(drive)).clamp(-self.v_max - 1, self.v_max)
        vl = v - FloorSTE.apply(v / 2 ** self.a.k1)
        s = SpikeFn.apply((vl - self.a.theta) / self.a.theta)
        return vl * (1 - s), s

    def forward(self, x, session):
        """x: (B, T, n_in) in {0, 1}; session: (B,) the session of each chunk. Returns the read-out and the integer
        outputs y of the circuit."""
        a = self.a
        B, T, _ = x.shape
        current = torch.cat([torch.bmm(x, self.q(self.w1)[session]), x @ self.q(self.w1_shared)], 2)
        current = current + self.q(self.bias1)[session][:, None, :]
        Wr = self.q(self.wr)
        W2s = self.q(self.w2)[session]
        v = torch.zeros(B, a.H, device=x.device)
        s = torch.zeros(B, a.H, device=x.device)
        o = torch.zeros(B, 2, device=x.device)
        outputs = []
        for t in range(T):
            v, s = self.lif(v, current[:, t] + s @ Wr)
            o = o - FloorSTE.apply(o / 2 ** a.k2) + torch.einsum("bh,bhc->bc", s, W2s)
            o = o.clamp(-self.o_max - 1, self.o_max)
            outputs.append(o)
        y = torch.stack(outputs, 1)
        return self.g[session][:, None, :] * y / OUT_SCALE + self.b[session][:, None, :], y

    def session_arrays(self, i):
        """The integer weights of one session: W1 (97 x H, the bias as row 96), W2, Wr."""
        def f(t):
            return t.detach().cpu().numpy().astype(np.int64)
        W1 = np.concatenate([f(self.q(self.w1)[i]), f(self.q(self.w1_shared))], 1)
        return np.concatenate([W1, f(self.q(self.bias1))[i][None]], 0), f(self.q(self.w2))[i], f(self.q(self.wr))


def parse_args():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sessions", nargs="+", default=SESSIONS)
    ap.add_argument("--data", type=Path, required=True)
    ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--H", type=int, default=96)
    ap.add_argument("--ns", type=int, default=80, help="neurons with per-session input weights (in the SRAM block)")
    ap.add_argument("--theta", type=int, default=256)
    ap.add_argument("--k1", type=int, default=4)
    ap.add_argument("--k2", type=int, default=4)
    ap.add_argument("--v_bits", type=int, default=20, help="membrane width during training (no saturation)")
    ap.add_argument("--o_bits", type=int, default=24, help="output width during training (no saturation)")
    ap.add_argument("--circuit_v_bits", type=int, default=14)
    ap.add_argument("--circuit_o_bits", type=int, default=16)
    ap.add_argument("--steps", type=int, default=1500)
    ap.add_argument("--batch", type=int, default=64, help="chunks per step, divided evenly over the sessions")
    ap.add_argument("--L", type=int, default=256, help="bins per chunk")
    ap.add_argument("--warm", type=int, default=64, help="bins of a chunk before the loss counts")
    ap.add_argument("--eval_every", type=int, default=100)
    ap.add_argument("--lr", type=float, default=2.0)
    ap.add_argument("--drop", type=float, default=0.1)
    ap.add_argument("--w_init", type=float, default=40.0)
    ap.add_argument("--wbits", type=int, default=8)
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--deterministic", action="store_true")
    ap.add_argument("--cpu", action="store_true")
    ap.add_argument("--score_test", action="store_true",
                    help="also score the circuit on the test block at the end (RULES.md, section 5: choosing among "
                         "trained models by this score is allowed)")
    return ap.parse_args()


def load_session(data_dir, name, device):
    """The blocks of one session; labels normalised with the statistics of the training block (float64, rounded)."""
    d = np.load(data_dir / f"{name}.npz")
    X = d["spikes"].astype(np.float32)
    V = d["vel"].astype(np.float32)
    tr, va, te = contiguous(d["ind_train"]), contiguous(d["ind_val"]), contiguous(d["ind_test"])
    mu = np.round(V[tr[0]:tr[1]].astype(np.float64).mean(0), 8).astype(np.float32)
    sd = np.round(V[tr[0]:tr[1]].astype(np.float64).std(0), 8).astype(np.float32)
    Vn = ((V - mu) / sd).astype(np.float32)
    return {"name": name, "X": X, "V": V, "mu": mu, "sd": sd, "tr": tr, "va": va, "te": te,
            "hidden": bool(d["test_labels_hidden"]) if "test_labels_hidden" in d.files else False,
            "Xtr": torch.from_numpy(X[tr[0]:tr[1]]).to(device), "Ytr": torch.from_numpy(Vn[tr[0]:tr[1]]).to(device),
            "Xva": torch.from_numpy(X[va[0]:va[1]]).to(device), "Yva": torch.from_numpy(Vn[va[0]:va[1]]).to(device)}


def main():
    a = parse_args()
    if a.deterministic:
        os.environ.setdefault("CUBLAS_WORKSPACE_CONFIG", ":4096:8")
        torch.use_deterministic_algorithms(True, warn_only=True)
        torch.backends.cudnn.benchmark = False
    torch.manual_seed(a.seed)
    np.random.seed(a.seed)
    device = torch.device("cuda" if torch.cuda.is_available() and not a.cpu else "cpu")

    S = [load_session(a.data, name, device) for name in a.sessions]
    n_in = S[0]["X"].shape[1]
    per_session = max(1, a.batch // len(S))
    model = SplitQSNN(a, len(S), n_in).to(device)
    weights = [p for n, p in model.named_parameters() if n not in ("g", "b")]
    opt = torch.optim.Adam([{"params": weights, "lr": a.lr}, {"params": [model.g, model.b], "lr": 1e-2}])
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, a.steps, eta_min=a.lr * 0.05)

    def validation_r2(chunk=2048):
        model.eval()
        r2s = []
        with torch.no_grad():
            for i, s in enumerate(S):
                n = (s["Xva"].shape[0] // chunk) * chunk
                xb = s["Xva"][:n].reshape(-1, chunk, n_in)
                pred, _ = model(xb, torch.full((xb.shape[0],), i, device=device, dtype=torch.long))
                r2s.append(r2_neurobench(pred.reshape(-1, 2).cpu().numpy(), s["Yva"][:n].reshape(-1, 2).cpu().numpy()))
        return r2s

    # ---- training: every step draws chunks from every session
    best, best_step, best_state, history = -1e9, None, None, []
    t0 = time.time()
    for step in range(a.steps):
        model.train()
        xs, ys, idx = [], [], []
        for i, s in enumerate(S):
            n_train = s["tr"][1] - s["tr"][0]
            starts = torch.randint(0, n_train - a.L, (per_session,), device=device)
            index = starts[:, None] + torch.arange(a.L, device=device)[None]
            xs.append(s["Xtr"][index])
            ys.append(s["Ytr"][index])
            idx.append(torch.full((per_session,), i, device=device, dtype=torch.long))
        x, y, session = torch.cat(xs), torch.cat(ys), torch.cat(idx)
        pred, _ = model(x, session)
        loss = ((pred[:, a.warm:] - y[:, a.warm:]) ** 2).mean()
        opt.zero_grad()
        loss.backward()
        opt.step()
        sched.step()
        if step % a.eval_every == a.eval_every - 1 or step == a.steps - 1:
            r2s = validation_r2()
            history.append({"step": step + 1, "loss": loss.item(), "val_r2_batched": r2s})
            print(f"step {step + 1:5d} loss {loss.item():.4f} val R² " + " ".join(f"{r:.4f}" for r in r2s)
                  + f" mean {np.mean(r2s):.4f} ({time.time() - t0:.0f}s)", flush=True)
            if np.mean(r2s) > best:
                best, best_step = np.mean(r2s), step + 1
                best_state = {k: v.detach().cpu().clone() for k, v in model.state_dict().items()}
    model.load_state_dict(best_state)
    model.eval()

    # ---- per session: the cross-check, the circuit's accuracy, the export
    summary = {"args": {k: v for k, v in vars(a).items() if k not in ("data", "out")}, "best_step": best_step,
               "shared": ["W1 of neurons ns..H-1", "Wr"],
               "per_session": ["W1 of neurons 0..ns-1", "bias row", "W2", "affine read-out"],
               "sram_bytes_per_session": n_in * a.ns, "torch": torch.__version__, "numpy": np.__version__,
               "sessions": {}, "history": history}
    for i, s in enumerate(S):
        W1s, W2s, Wrs = model.session_arrays(i)
        # the integer model at the training widths must reproduce the torch model exactly (nothing saturated)
        n_check = 2048
        x_check = s["X"][s["va"][0]:s["va"][0] + n_check]
        with torch.no_grad():
            _, y_torch = model(torch.from_numpy(x_check).to(device)[None], torch.tensor([i], device=device))
        y_int, _ = IntSNN(W1s, W2s, a.theta, a.k1, a.k2, a.v_bits, a.o_bits, Wr=Wrs).run(x_check > 0.5)
        if not np.array_equal(y_int, y_torch[0].cpu().numpy().astype(np.int64)):
            sys.exit(f"{s['name']}: the integer model differs from the torch model at {a.v_bits}/{a.o_bits} bits")
        # the circuit saturates at its narrower widths after every add: its accuracy is that of the integer model
        circuit = IntSNN(W1s, W2s, a.theta, a.k1, a.k2, a.circuit_v_bits, a.circuit_o_bits, Wr=Wrs)
        gain = model.g[i].detach().cpu().numpy() * s["sd"] / OUT_SCALE
        offset = model.b[i].detach().cpu().numpy() * s["sd"] + s["mu"]
        Yv, _ = circuit.run(s["X"][s["va"][0]:s["va"][1]] > 0.5)
        r2_val = r2_neurobench(gain * Yv + offset, s["V"][s["va"][0]:s["va"][1]])
        r2_test = None
        if a.score_test and not s["hidden"]:
            Yt, _ = circuit.run(s["X"][s["te"][0]:s["te"][1]] > 0.5)
            r2_test = r2_neurobench(gain * Yt + offset, s["V"][s["te"][0]:s["te"][1]])
        print(f"{s['name']}: cross-check ok; circuit ({a.circuit_v_bits}/{a.circuit_o_bits} bits) val R² {r2_val:.4f}"
              + ("" if r2_test is None else f" | test R² {r2_test:.4f}"), flush=True)
        out = a.out / s["name"]
        out.mkdir(parents=True, exist_ok=True)
        arrays = {"W1": W1s.astype(np.int8), "W2": W2s.astype(np.int8), "Wr": Wrs.astype(np.int8), "theta": a.theta,
                  "k1": a.k1, "k2": a.k2, "v_bits": a.circuit_v_bits, "o_bits": a.circuit_o_bits, "ns": a.ns,
                  "G": model.g[i].detach().cpu().numpy(), "B": model.b[i].detach().cpu().numpy(),
                  "vel_mean": s["mu"], "vel_std": s["sd"]}
        np.savez(out / "model_int.npz", **arrays)
        summary["sessions"][s["name"]] = {"val_r2_circuit": r2_val, "test_r2_circuit": r2_test}
    tests = [v["test_r2_circuit"] for v in summary["sessions"].values()]
    summary["val_r2_circuit_mean"] = float(np.mean([v["val_r2_circuit"] for v in summary["sessions"].values()]))
    summary["test_r2_circuit_mean"] = None if None in tests else float(np.mean(tests))
    with open(a.out / "train.json", "w") as f:
        json.dump(summary, f, indent=1)
    print(f"best step {best_step}; mean validation R² (circuit) {summary['val_r2_circuit_mean']:.4f}"
          + ("" if None in tests else f"; mean test R² (circuit) {summary['test_r2_circuit_mean']:.4f}")
          + f"; saved {a.out}")


if __name__ == "__main__":
    main()
