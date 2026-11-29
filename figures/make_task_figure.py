#!/usr/bin/env python3
"""Draw the figure of the task in README.md: the spikes that enter the circuit and the velocity that leaves it.

Usage: make_task_figure.py <submission dir> <session> <prepared .npz> <out.txt> <figure.png> [--start BIN]
                           [--seconds S]
<out.txt> is the output of a simulation of the submission on the session's test block (tb/run_rtl.sh); the figure
shows S seconds of it from test bin BIN, next to the spikes and the recorded velocity of the same bins. The figure of
README.md is the baseline on the first 5000 test bins of one session:

    tb/run_rtl.sh submissions/baseline indy_20170131_02 data/streams/indy_20170131_02/test_w5000.hex work/fig
    figures/make_task_figure.py submissions/baseline indy_20170131_02 data/prepared/indy_20170131_02.npz \
        work/fig/out.txt figures/task.png --start 3500

Needs matplotlib, which the challenge itself does not use (pip install matplotlib).
"""
import argparse
import json
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch  # noqa: E402

BIN_S = 0.004
MM_PER_BIN_TO_CM_PER_S = 0.1 / BIN_S          # the labels are millimetres per bin
INK, QUIET, HAIRLINE = "#191919", "#666666", "#d9d9d9"
RECORDED, DECODED, SPIKE = "#257de0", "#f47230", "#444444"


def style(ax):
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
    for side in ("left", "bottom"):
        ax.spines[side].set_color(HAIRLINE)
    ax.tick_params(colors=QUIET, labelsize=9, length=3, color=HAIRLINE)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("submission", help="the submission directory, for the read-out constants of submission.json")
    ap.add_argument("session")
    ap.add_argument("npz", help="data/prepared/<session>.npz")
    ap.add_argument("out", help="out.txt of a simulation on the test block")
    ap.add_argument("figure", help="the PNG file to write")
    ap.add_argument("--start", type=int, default=0, help="first test bin shown (default 0)")
    ap.add_argument("--seconds", type=float, default=2.0, help="length of the window (default 2)")
    a = ap.parse_args()

    n = round(a.seconds / BIN_S)
    data = np.load(a.npz)
    first = int(data["ind_test"][0]) + a.start
    spikes = data["spikes"][first:first + n]
    recorded = data["vel"][first:first + n].astype(np.float64) * MM_PER_BIN_TO_CM_PER_S
    rows = np.loadtxt(a.out, usecols=(1, 2))[a.start:a.start + n]
    affine = json.load(open(Path(a.submission, "submission.json")))["sessions"][a.session]["affine"]
    decoded = np.stack([affine[axis][0] * rows[:, i] + affine[axis][1] for i, axis in enumerate("xy")], axis=1)
    decoded *= MM_PER_BIN_TO_CM_PER_S
    t = np.arange(n) * BIN_S

    plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10})
    fig = plt.figure(figsize=(11, 3.4), facecolor="white")
    grid = fig.add_gridspec(2, 3, width_ratios=[4, 2.1, 4], left=0.05, right=0.985, top=0.8, bottom=0.15,
                            wspace=0.16, hspace=0.3)
    seconds = np.arange(0, a.seconds + 1e-9, 0.5)

    raster = fig.add_subplot(grid[:, 0])
    when, channel = np.nonzero(spikes)
    raster.plot(t[when], channel + 1, "|", color=SPIKE, markersize=2.6, markeredgewidth=0.8)
    raster.set_xlim(0, a.seconds)
    raster.set_ylim(0, 97)
    raster.set_yticks([1, 96])
    raster.set_xticks(seconds, [f"{x:g}" for x in seconds])
    raster.set_xlabel("time (s)", color=QUIET, fontsize=9)
    raster.set_ylabel("electrode", color=QUIET, fontsize=9, labelpad=-8)
    raster.set_title("In: the spikes of 96 electrodes", loc="left", color=INK, fontsize=11, fontweight="bold",
                     pad=24)
    raster.text(0, 1.035, "one mark: a spike on that electrode within 4 ms", transform=raster.transAxes,
                color=INK, fontsize=9, va="bottom")
    style(raster)

    limit = 1.08 * max(np.abs(recorded).max(), np.abs(decoded).max())
    for i, axis in enumerate("xy"):
        ax = fig.add_subplot(grid[i, 2])
        ax.axhline(0, color=HAIRLINE, linewidth=0.8)
        ax.plot(t, recorded[:, i], color=RECORDED, linewidth=1.8, solid_capstyle="round", label="recorded")
        ax.plot(t, decoded[:, i], color=DECODED, linewidth=1.8, solid_capstyle="round",
                label="decoded by the baseline circuit")
        ax.set_xlim(0, a.seconds)
        ax.set_ylim(-limit, limit)
        ax.set_ylabel(f"{axis} (cm/s)", color=QUIET, fontsize=9)
        ax.set_xticks(seconds, [f"{x:g}" for x in seconds])
        style(ax)
        if i == 0:
            ax.set_title("Out: the velocity of the finger, every 4 ms", loc="left", color=INK, fontsize=11,
                         fontweight="bold", pad=24)
            ax.tick_params(labelbottom=False)
            ax.legend(loc="lower left", bbox_to_anchor=(0, 1.0), ncol=2, frameon=False, fontsize=9,
                      labelcolor=INK, handlelength=1.6, columnspacing=1.6, borderaxespad=0.2)
        else:
            ax.set_xlabel("time (s)", color=QUIET, fontsize=9)

    middle = fig.add_subplot(grid[:, 1])
    middle.set_axis_off()
    middle.set_xlim(0, 1)
    middle.set_ylim(0, 1)
    middle.add_patch(FancyBboxPatch((0.17, 0.3), 0.66, 0.4, boxstyle="round,pad=0.02,rounding_size=0.05",
                                    facecolor="#f4f4f4", edgecolor=QUIET, linewidth=1.2))
    middle.text(0.5, 0.59, "your circuit", ha="center", va="center", color=INK, fontsize=12, fontweight="bold")
    middle.text(0.5, 0.475, "at most 10 µW", ha="center", va="center", color=INK, fontsize=10)
    middle.text(0.5, 0.385, "open 130 nm process", ha="center", va="center", color=QUIET, fontsize=8.5)
    for x0, x1 in ((0.0, 0.14), (0.86, 1.0)):
        middle.add_patch(FancyArrowPatch((x0, 0.5), (x1, 0.5), arrowstyle="-|>", mutation_scale=14, color=QUIET,
                                         linewidth=1.4))
    fig.savefig(a.figure, dpi=200, facecolor="white")
    print(f"{a.figure}: {a.session}, test bins {a.start} to {a.start + n - 1}")


if __name__ == "__main__":
    main()
