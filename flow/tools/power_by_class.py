#!/usr/bin/env python3
"""The average power of one measurement split by kind of cell (the tables of TIPS.md), with the root-clock correction
of flow/tools/root_clock_correction.py applied cell by cell. The classes add up to the measured p_total_uW within a
few nW: OpenSTA's per-instance report and its group table, from which p_total_uW is taken, differ by that much.

Usage: power_by_class.py <measure dir> [--json out.json]
Reads <measure dir>/gls/design.nl.v, <measure dir>/power/power.json (the clock duty), the per-instance report of the
OpenSTA run the power was taken from (power/sta_macro for designs with SRAM22 macros, else power/sta) and that of the
run with the clock alone (power/sta_clock), from which the correction takes the power the clock causes.

A buffer or an inverter belongs to a clock tree when the clock passes through it: to the root clock tree between the
clock port and the first clock gates, to the gated clock trees behind a clock gate. Every other buffer or inverter is
in "buffers and inverters", whatever its cell type: the timing repair also uses clkbuf cells on data wires.
"""
import argparse
import json
from collections import Counter, defaultdict
from pathlib import Path

from root_clock_correction import OUTPUT_PINS, SUPPLY_PINS, read_netlist, read_report, root_network

FLOPS = ("dfxtp", "dfrtp", "dfrtn", "dfstp", "dfbbp", "dfbbn", "dfrbp", "dfxbp", "edfxtp", "edfxbp", "sdf")
LATCHES = ("dlxtp", "dlxtn", "dlxbp", "dlxbn", "dlrtp", "dlrtn", "dlrbp", "dlrbn")
CLOCK_GATES = ("dlclkp", "sdlclkp")
DELAY_CELLS = ("dlygate", "dlymetal", "dlybuf", "clkdlybuf", "clkdlyinv")
BUFFERS = ("buf", "inv", "clkbuf", "clkinv")


def gated_trees(cells, root):
    """The buffers and inverters between the clock gates and the cells that they clock: a set of instance names."""
    sinks = defaultdict(list)
    for name, (_, pins) in cells.items():
        for pin, net in pins.items():
            if pin not in OUTPUT_PINS and pin not in SUPPLY_PINS:
                sinks[net].append(name)
    todo = [cells[name][1].get("GCLK") for name, kind in root.items() if kind == "gate"]
    gated, seen = set(), {None}
    while todo:
        net = todo.pop()
        if net in seen:
            continue
        seen.add(net)
        for name in sinks[net]:
            cell, pins = cells[name]
            kind = cell.replace("sky130_fd_sc_hd__", "")
            inputs = [p for p in pins if p not in OUTPUT_PINS and p not in SUPPLY_PINS]
            if kind.startswith(CLOCK_GATES):                 # a clock gate behind a clock gate
                todo.append(pins.get("GCLK"))
            elif kind.startswith(BUFFERS + DELAY_CELLS) and len(inputs) == 1:
                gated.add(name)
                todo += [pins[p] for p in OUTPUT_PINS if p in pins]
    return gated


def cell_class(cell, name, root, gated):
    kind = cell.replace("sky130_fd_sc_hd__", "")
    if cell.startswith("sram22_"):
        return "memory block"
    if not cell.startswith("sky130_"):
        return "not in the netlist"
    if kind.startswith(FLOPS):
        return "flip-flops"
    if kind.startswith(LATCHES):
        return "latches"
    if kind.startswith(CLOCK_GATES):
        return "clock gates"
    if root.get(name) == "buffer":
        return "root clock tree"
    if name in gated:
        return "gated clock trees"
    if kind.startswith(DELAY_CELLS):
        return "hold delay cells"
    if kind.startswith(BUFFERS):
        return "buffers and inverters"
    if kind.startswith(("fill", "decap", "tapvpwrvgnd", "diode")):
        return "fill, tap and decap cells"
    return "logic"


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("measure_dir", type=Path, help="the out dir of flow/measure.sh")
    ap.add_argument("--json", default=None, help="the classes as JSON")
    a = ap.parse_args()

    power_json = json.load(open(a.measure_dir / "power" / "power.json"))
    duty = power_json["clock_duty"]
    report_dir = a.measure_dir / "power" / "sta_macro"
    if not report_dir.is_dir():
        report_dir = a.measure_dir / "power" / "sta"
    cells = read_netlist(a.measure_dir / "gls" / "design.nl.v")
    root = root_network(cells, "clk")
    gated = gated_trees(cells, root)
    power = read_report(report_dir / "power_vcd_by_instance.rpt")
    clock_only = a.measure_dir / "power" / "sta_clock" / "power_vcd_by_instance.rpt"
    if not clock_only.is_file():
        raise SystemExit(f"no {clock_only}: measure again with the current flow/power.sh")
    clock_power = read_report(clock_only)

    totals, counts = defaultdict(lambda: [0.0, 0.0, 0.0]), Counter()
    for name, (internal, switching, leakage, _) in power.items():
        group = cell_class(cells.get(name, ("?", {}))[0], name, root, gated)
        counts[group] += 1
        kind = root.get(name)                            # the root-clock correction of root_clock_correction.py
        if kind and name in clock_power:
            internal -= (1 - duty) * clock_power[name][0]
            if kind == "buffer":
                switching -= (1 - duty) * clock_power[name][1]
        for i, value in enumerate((internal, switching, leakage)):
            totals[group][i] += value * 1e6

    rows = sorted(totals.items(), key=lambda item: -sum(item[1]))
    total = sum(sum(v) for v in totals.values())
    print(f"{'class':30s} {'cells':>9s} {'internal':>9s} {'switching':>10s} {'leakage':>8s} {'total µW':>9s}")
    for group, (internal, switching, leakage) in rows:
        print(f"{group:30s} {counts[group]:9d} {internal:9.3f} {switching:10.3f} {leakage:8.3f} "
              f"{internal + switching + leakage:9.3f}")
    print(f"{'total':30s} {sum(counts.values()):9d} {'':9s} {'':10s} {'':8s} {total:9.3f}   "
          f"(power.json: {power_json['p_total_uW']:.3f} µW)")
    if a.json:
        json.dump({"p_total_uW": power_json["p_total_uW"], "sum_uW": total,
                   "classes": {g: {"cells": counts[g], "internal_uW": v[0], "switching_uW": v[1], "leakage_uW": v[2],
                                   "total_uW": sum(v)} for g, v in rows}}, open(a.json, "w"), indent=1)


if __name__ == "__main__":
    main()
