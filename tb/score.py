#!/usr/bin/env python3
"""NeuroBench R² of a testbench output file against the labels of a session.

Usage: score.py <submission.json> <session> <prepared .npz> <out.txt> [--block test] [--start 0] [--json file]
The output file holds one line per bin (bin x y latency_ns t_out_ns), bin 0 being the first bin of the block (+ start).
The read-out is the affine map of the submission per axis and session, v = a * out + b, in the units of the labels; the
constants are read through evaluate/subm.py, which checks them.
R² per axis = 1 - sum((label - v)^2) / (N var(label)), computed in float64; the score is the mean of the two axes.
Prints one line, the R² and that of each axis; --json writes every number, with the latencies.
"""
import argparse
import json
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "evaluate"))
import subm  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("submission", help="the submission.json, for the read-out constants of the session")
    ap.add_argument("session", help="the session, e.g. indy_20160630_01")
    ap.add_argument("npz", help="the prepared session, data/prepared/<session>.npz")
    ap.add_argument("out", help="the output file of the testbench (out.txt)")
    ap.add_argument("--block", default="test", help="the block the stream was made from (default: test)")
    ap.add_argument("--start", type=int, default=0, help="the first bin of the stream within the block (default 0)")
    ap.add_argument("--json", default=None, help="write every number of the result to this file")
    a = ap.parse_args()

    try:
        affine = subm.affine(subm.load(a.submission), a.session)
    except subm.Refused as error:
        sys.exit(f"{a.submission}: {error}")
    data = np.load(a.npz)
    first = int(data["ind_" + a.block][0]) + a.start
    rows = np.loadtxt(a.out, dtype=np.float64, ndmin=2, usecols=(0, 1, 2, 3))
    n_bins = rows.shape[0]
    if n_bins == 0:
        sys.exit(f"{a.out}: no output lines")
    if not np.array_equal(rows[:, 0], np.arange(n_bins)):
        sys.exit(f"{a.out}: the bins are not numbered 0, 1, 2, ... (missing or repeated lines)")
    labels = data["vel"][first:first + n_bins].astype(np.float64)
    if labels.shape[0] < n_bins:
        sys.exit(f"{a.out}: more output lines ({n_bins}) than bins in the block")
    if np.isnan(labels).any():
        sys.exit("the labels of this block are hidden in this data file")

    prediction = np.stack([affine["x"][0] * rows[:, 1] + affine["x"][1],
                           affine["y"][0] * rows[:, 2] + affine["y"][1]], axis=1)
    r2 = []
    for i in range(2):
        variance = labels[:, i].var()
        residual = np.sum((labels[:, i] - prediction[:, i]) ** 2)
        r2.append(float(1.0 - residual / (variance * n_bins)) if variance > 0 else float("nan"))
    result = {
        "session": a.session, "block": a.block, "start": a.start, "bins": int(n_bins),
        "r2_x": r2[0], "r2_y": r2[1], "r2": float(np.mean(r2)),
        "latency_ns_max": float(rows[:, 3].max()), "latency_ns_mean": float(rows[:, 3].mean()),
    }
    three = lambda value: f"{round(value, 3) + 0.0:.3f}"         # + 0.0: a value that rounds to zero is not -0.000
    print(f"R² {three(result['r2'])} (x {three(r2[0])}, y {three(r2[1])}) over {n_bins} bins")
    if a.json:
        json.dump(result, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
