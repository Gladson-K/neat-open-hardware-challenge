#!/usr/bin/env python3
"""Compare a testbench output file with the integer reference model, bin by bin, and report the R² of both.

Usage: check_bitexact.py <model dir> <prepared .npz> <tb output file> [--start S] [--v_bits N] [--o_bits N]
The testbench output has one line per bin, <bin> <x> <y> <latency_ns> <t_out_ns>, the bins counted from the first
test bin (+ start). The state widths default to those stored in the model (v_bits, o_bits). Exit status 1 when any bin
differs.
"""
import argparse
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
from snn_int import IntSNN, affine_from_model, r2_neurobench  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("model", type=Path, help="the folder of the session's integer model, models/<session>")
    ap.add_argument("npz", type=Path, help="the prepared session, data/prepared/<session>.npz")
    ap.add_argument("out", type=Path, help="the output file of the testbench (out.txt)")
    ap.add_argument("--start", type=int, default=0, help="the first test bin of the stream (default 0)")
    ap.add_argument("--v_bits", type=int, default=None, help="the width of the membranes (default: the model's)")
    ap.add_argument("--o_bits", type=int, default=None, help="the width of the outputs (default: the model's)")
    a = ap.parse_args()

    model = np.load(a.model / "model_int.npz")
    data = np.load(a.npz)
    first = int(data["ind_test"][0]) + a.start
    rows = np.loadtxt(a.out, dtype=np.int64, ndmin=2, usecols=(0, 1, 2))
    n_bins = rows.shape[0]
    v_bits = a.v_bits or int(model["v_bits"])
    o_bits = a.o_bits or int(model["o_bits"])

    Wr = model["Wr"] if "Wr" in model.files else None
    reference = IntSNN(model["W1"], model["W2"], int(model["theta"]), int(model["k1"]), int(model["k2"]),
                       v_bits, o_bits, Wr=Wr)
    Y_ref, spikes = reference.run(data["spikes"][first:first + n_bins] > 0)
    Y_tb = rows[:, 1:3]
    mismatches = np.flatnonzero((Y_ref != Y_tb).any(axis=1))

    affine = affine_from_model(model)
    gain = np.array([affine["x"][0], affine["y"][0]])
    offset = np.array([affine["x"][1], affine["y"][1]])
    labels = data["vel"][first:first + n_bins]
    print(f"bins {n_bins} at {v_bits}/{o_bits} bits, mismatching bins {len(mismatches)}, "
          f"hidden spikes per bin {spikes.mean():.3f}")
    print(f"R² reference model {r2_neurobench(gain * Y_ref + offset, labels):.4f}   "
          f"R² testbench output {r2_neurobench(gain * Y_tb + offset, labels):.4f}")
    if len(mismatches):
        i = int(mismatches[0])
        print(f"first mismatch at bin {i}: testbench {Y_tb[i].tolist()}, reference {Y_ref[i].tolist()}")
        sys.exit(1)
    print("BIT-EXACT")


if __name__ == "__main__":
    main()
