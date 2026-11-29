#!/usr/bin/env python3
"""The real-time summary of a testbench run, decided from its output file (RULES.md, section 2; INTERFACE.md).

Usage: rt_stats.py <out.txt> <sim.log> --bins N [-o stats.json] [--summary] [--extra key=value ...]
out.txt has one line per bin, "<bin> <x> <y> <latency_ns> <t_out_ns>", t_out_ns being the time of the output from the
start of the bin. Real time is met ("pass") when out.txt holds the N bins of the run, numbered 0 to N-1, and every
output came before the next bin started (t_out_ns < 4 ms; a later one is an overrun). From out.txt: bins, overruns,
latency_ns_mean, latency_ns_max and t_out_ns_max. From the last "RT:" line of the log, for information: events,
clk_cycles_in_window, window_ns, active_ns_mean and active_ns_max, and cycles_per_bin = clk_cycles_in_window / bins.
In the runs that count, the synthesis view and the gate-level netlist, the design cannot print to the log.
Prints the JSON, or one line with --summary; the exit status is 0 when real time is met.
"""
import argparse
import json
import math
import re

BIN_NS = 4_000_000


def number(value):
    return float(value) if any(c in value for c in ".eE") else int(value)


def rows_of(path):
    """The lines of out.txt as (bin, x, y, latency_ns, t_out_ns); None when a line is malformed."""
    try:
        lines = [line.split() for line in open(path, errors="replace") if line.strip()]
    except OSError:
        return []
    rows = []
    for fields in lines:
        try:
            row = (int(fields[0]), int(fields[1]), int(fields[2]), float(fields[3]), float(fields[4]))
        except (ValueError, IndexError):
            return None
        if len(fields) != 5 or not all(math.isfinite(v) for v in row[3:]):
            return None
        rows.append(row)
    return rows


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("out_txt", help="the output file of the testbench (out.txt)")
    ap.add_argument("log", help="the log of the simulation (sim.log)")
    ap.add_argument("--bins", type=int, required=True, help="the number of bins of the run")
    ap.add_argument("-o", "--out", default=None, help="the summary as JSON")
    ap.add_argument("--summary", action="store_true", help="print one line for people")
    ap.add_argument("--extra", nargs="*", default=[], help="further key=value pairs to record (numbers)")
    a = ap.parse_args()

    rows = rows_of(a.out_txt)
    stats = {"bins_expected": a.bins, "well_formed": rows is not None}
    rows = rows or []
    latencies, t_out = [r[3] for r in rows], [r[4] for r in rows]
    stats.update({
        "bins": len(rows),
        "numbered": [r[0] for r in rows] == list(range(len(rows))),
        "overruns": sum(t >= BIN_NS for t in t_out),
        "latency_ns_mean": sum(latencies) / len(rows) if rows else None,
        "latency_ns_max": max(latencies, default=None),
        "t_out_ns_max": max(t_out, default=None),
    })
    try:
        log = open(a.log, errors="ignore").read()
    except OSError:
        log = ""
    lines = re.findall(r"^RT: (.*)$", log, re.M)
    info = dict(item.split("=", 1) for item in lines[-1].split() if "=" in item) if lines else {}
    for key in ("events", "clk_cycles_in_window", "window_ns", "active_ns_mean", "active_ns_max"):
        try:
            stats[key] = number(info[key])
        except (KeyError, ValueError):
            stats[key] = None
    stats["cycles_per_bin"] = (stats["clk_cycles_in_window"] / len(rows)
                               if rows and stats["clk_cycles_in_window"] is not None else None)
    stats["pass"] = (stats["well_formed"] and stats["numbered"] and len(rows) == a.bins > 0
                     and stats["overruns"] == 0)
    stats.update({key: number(value) for key, value in (item.split("=", 1) for item in a.extra)})
    if a.out:
        json.dump(stats, open(a.out, "w"), indent=1)
    if a.summary:
        verdict = "real time met" if stats["pass"] else "real time NOT met"
        print(f"{verdict} ({a.out_txt}): {len(rows)} of {a.bins} bins, {stats['overruns']} overruns"
              + ("" if stats["well_formed"] and stats["numbered"] else ", malformed or misnumbered lines"))
    else:
        print(json.dumps(stats, indent=1))
    raise SystemExit(0 if stats["pass"] else 1)


if __name__ == "__main__":
    main()
