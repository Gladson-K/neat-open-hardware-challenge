#!/usr/bin/env python3
"""Draw the waveform of one bin for INTERFACE.md: the example of its table, a bin with two events.

Usage: make_bin_figure.py <figure.png>
Rising clock edge k is at time k. The testbench changes its signals after falling edges; the signals of the circuit
are those of one possible design. Needs matplotlib, which the challenge itself does not use (pip install matplotlib).
"""
import argparse

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

INK, QUIET, HAIRLINE = "#191919", "#666666", "#d9d9d9"
TESTBENCH, CIRCUIT = "#257de0", "#f47230"
LAST_EDGE, END = 13, 15.0                  # the clock stops after rising edge 13: two edges after the testbench
                                           # saw clk_req at 0, on edge 11
RESULT_EDGE = 10                           # edge n+1 of the table, with n = 9
HIGH = 0.56                                # height of a logic 1; the rows are 1 apart


def level(ax, row, changes, colour, value=0):
    """A logic signal that starts at the given value and toggles at the given times."""
    xs, ys = [0.5], [row + HIGH * value]
    for t in changes:
        xs += [t, t]
        ys += [row + HIGH * value, row + HIGH * (1 - value)]
        value = 1 - value
    xs.append(END)
    ys.append(row + HIGH * value)
    ax.plot(xs, ys, color=colour, linewidth=1.8, solid_joinstyle="miter")


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("figure", help="the PNG file to write")
    a = ap.parse_args()

    plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 10})
    fig, ax = plt.subplots(figsize=(10, 3.7), facecolor="white")
    fig.subplots_adjust(left=0.105, right=0.985, top=0.88, bottom=0.14)
    rows = {"clk": 6, "ev_valid": 5, "ev_ch": 4, "ev_ready": 3, "tick": 2, "out_valid": 1, "clk_req": 0}

    for edge in range(1, LAST_EDGE + 1):
        ax.plot([edge, edge], [-0.2, 6 + HIGH], color=HAIRLINE, linewidth=0.8, zorder=0)
    clock = [t for edge in range(1, LAST_EDGE + 1) for t in (edge, edge + 0.5)]
    level(ax, rows["clk"], clock, TESTBENCH)
    level(ax, rows["ev_valid"], [1.5, 3.5, 4.5, 5.5], TESTBENCH)
    for start, end, channel in ((1.5, 3.5, "12"), (4.5, 5.5, "57")):
        y = rows["ev_ch"]
        ax.fill([start, start + 0.1, end - 0.1, end, end - 0.1, start + 0.1],
                [y + HIGH / 2, y + HIGH, y + HIGH, y + HIGH / 2, y, y], facecolor="white", edgecolor=TESTBENCH,
                linewidth=1.8)
        ax.text((start + end) / 2, y + HIGH / 2, channel, ha="center", va="center", color=INK, fontsize=9)
    for start, end in ((0.5, 1.5), (3.5, 4.5), (5.5, END)):
        ax.plot([start, end], [rows["ev_ch"] + HIGH / 2] * 2, color=TESTBENCH, linewidth=1.8)
    level(ax, rows["tick"], [6.5, 7.5], TESTBENCH)
    level(ax, rows["ev_ready"], [1.5, 2.08, 6.5, RESULT_EDGE + 0.08], CIRCUIT, value=1)
    level(ax, rows["out_valid"], [RESULT_EDGE - 0.92, RESULT_EDGE + 0.08], CIRCUIT)
    level(ax, rows["clk_req"], [1.5, RESULT_EDGE + 0.08], CIRCUIT)

    for name, row in rows.items():
        ax.text(0.3, row + HIGH / 2, name, ha="right", va="center", color=INK, fontsize=10, family="DejaVu Sans Mono")
    notes = {3: "event 12\naccepted", 5: "event 57\naccepted", 7: "tick: the bin\nis complete",
             RESULT_EDGE: "result on\nout_x, out_y", 13.75: "the clock stops\nuntil the next bin"}
    for x, text in notes.items():
        ax.text(x, -0.45, text, ha="center", va="top", color=QUIET, fontsize=8.5, linespacing=1.15)
    for edge in range(1, LAST_EDGE + 1):
        ax.text(edge, 6 + HIGH + 0.15, str(edge), ha="center", va="bottom", color=QUIET, fontsize=8.5)
    ax.text(0.3, 6 + HIGH + 0.15, "rising edge", ha="right", va="bottom", color=QUIET, fontsize=8.5)
    ax.plot([], [], color=TESTBENCH, linewidth=1.8, label="driven by the testbench")
    ax.plot([], [], color=CIRCUIT, linewidth=1.8, label="driven by your circuit (one possible design)")
    ax.legend(loc="lower left", bbox_to_anchor=(0.0, 1.07), ncol=2, frameon=False, fontsize=9, labelcolor=INK,
              handlelength=1.6, columnspacing=1.6, borderaxespad=0)
    ax.set_xlim(0.5, END)
    ax.set_ylim(-0.2, 7.0)
    ax.set_axis_off()
    fig.savefig(a.figure, dpi=200, facecolor="white")
    print(a.figure)


if __name__ == "__main__":
    main()
