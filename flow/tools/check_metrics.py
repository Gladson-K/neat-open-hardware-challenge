#!/usr/bin/env python3
"""Decide from the metrics of a LibreLane run whether the hardened design is accepted (flow/harden.sh; RULES.md,
sections 2 and 7): routing DRC clean, setup and hold met at every corner, every register and latch clocked, no
power-grid violation, and at most CELL_CAP standard cells. Tap cells are not counted: their number grows with the core
area, not with the design.

Every corner of LibreLane's sign-off timing (OpenROAD.STAPostPNR: tt, ss and ff, each with nominal, minimum and
maximum parasitics) is checked: setup at the corners matching --setup-corners and hold at those matching
--hold-corners, by default all nine. The metrics must hold exactly these nine corners. The nominal typical corner
(--corner) is checked a second time with --signoff, the result of flow/tools/signoff_sta.tcl on the renamed netlist and
SPEF that the simulation and the power analysis read; with OpenSTA 2.7 the two agree.

LibreLane's slacks are post-route only if the run reached OpenROAD.STAPostPNR: otherwise its per-corner metrics keep
pre-placement values (LibreLane issue #1040). A run without a STAPostPNR step is rejected unless --signoff gives the
timing.

A register or latch whose clock pin no clock of the constraints reaches (clocked by a data signal such as tick, by the
output of another register, or by a clock made with ordinary logic) has no timed path at all, so its timing would
pass unseen: the run is rejected when the sign-off timing of any corner reports unclocked register or latch pins.

With --config (the configuration flow/tools/make_config.py wrote for the run), every variable of it must have the same
value in the run's resolved configuration (<run dir>/resolved.json); a difference rejects the run.

With --synth-stat (the run's Yosys reports/stat.json), cells left unmapped by synthesis reject the run. LibreLane
3.0.16's own check, which the configuration therefore disables, counts every cell type starting with `$`, including
the kept sub-modules of parametrised modules (named `$paramod...`); those are modules of the design, not unmapped cells.

Usage: check_metrics.py <run dir>/final/metrics.json [--signoff signoff.json] [--synth-stat stat.json]
                        [--config config.json] [--corner nom_tt_025C_1v80] [--setup-corners "*"]
                        [--hold-corners "*"] [--cell-cap 300000] [-o summary.json]
Prints a one-line summary and PASS or FAIL; exit status 0 on PASS. The summary's hold_only_failure says whether hold
was the only reason to reject the run (flow/harden.sh then tries a larger hold margin).
"""
import argparse
import fnmatch
import glob
import json
import os
import re
from decimal import Decimal

UNCLOCKED = re.compile(r"There (?:is|are) (\d+) unclocked register/latch pins?")
CORNERS = {f"{rc}_{pvt}" for rc in ("nom", "min", "max") for pvt in ("tt_025C_1v80", "ss_100C_1v60", "ff_n40C_1v95")}


def same(written, resolved):
    """A written configuration value and its resolved form agree (numbers by value; dictionaries on the written keys,
    since LibreLane adds the defaults of a macro's other fields)."""
    if isinstance(written, bool) or isinstance(resolved, bool):
        return written is resolved
    if isinstance(written, (int, float)) and isinstance(resolved, (int, float)):
        return Decimal(str(written)) == Decimal(str(resolved))
    if isinstance(written, dict) and isinstance(resolved, dict):
        return all(same(v, resolved.get(k)) for k, v in written.items())
    if isinstance(written, list) and isinstance(resolved, list):
        return len(written) == len(resolved) and all(same(a, b) for a, b in zip(written, resolved))
    return written == resolved


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("metrics", help="final/metrics.json of the LibreLane run")
    ap.add_argument("--corner", default="nom_tt_025C_1v80", help="the nominal corner (default: nom_tt_025C_1v80)")
    ap.add_argument("--cell-cap", type=int, default=300000, help="the most standard cells, tap cells not counted")
    ap.add_argument("--signoff", default=None, help="signoff.json of flow/tools/signoff_sta.tcl")
    ap.add_argument("--synth-stat", default=None, help="reports/stat.json of the run's Yosys synthesis")
    ap.add_argument("--config", default=None, help="the configuration written for the run (make_config.py)")
    ap.add_argument("--setup-corners", default="*", help="LibreLane corners at which setup must be met (glob)")
    ap.add_argument("--hold-corners", default="*", help="LibreLane corners at which hold must be met (glob)")
    ap.add_argument("-o", "--out", default=None, help="the verdict and the numbers as JSON")
    a = ap.parse_args()

    m = json.load(open(a.metrics))
    taps = m.get("design__instance__count__class:tap_cell", 0)
    all_cells = m.get("design__instance__count__stdcell")
    final_util = m.get("design__instance__utilization__stdcell", m.get("design__instance__utilization"))
    summary = {
        "cells": None if all_cells is None else all_cells - taps,
        "tap_cells": taps,
        "cell_area_um2": m.get("design__instance__area__stdcell"),
        "die_area_um2": m.get("design__die__area"),
        "core_area_um2": m.get("design__core__area"),
        "final_utilisation_pct": None if final_util is None else round(100 * final_util, 1),
        "setup_ws_ns": m.get(f"timing__setup__ws__corner:{a.corner}"),
        "hold_ws_ns": m.get(f"timing__hold__ws__corner:{a.corner}"),
        "drc_errors": m.get("route__drc_errors"),
        "power_grid_violations": m.get("design__power_grid_violation__count", 0),
        "antenna_violating_nets": m.get("antenna__violating__nets"),   # reported only: no antenna repair in the flow
        "corner": a.corner,
        "cell_cap": a.cell_cap,
    }
    final_dir = os.path.dirname(os.path.abspath(a.metrics))
    if os.path.basename(final_dir) == "final":
        sta_dirs = glob.glob(os.path.join(os.path.dirname(final_dir), "*-openroad-stapostpnr*"))
        summary["librelane_timing_post_route"] = bool(sta_dirs)
        counts = [int(n) for d in sta_dirs for report in glob.glob(os.path.join(d, "*", "checks.rpt"))
                  for n in UNCLOCKED.findall(open(report, errors="replace").read())]
        summary["unclocked_register_pins"] = max(counts, default=0)
    if a.signoff:
        signoff = json.load(open(a.signoff))
        summary["librelane_setup_ws_ns"] = summary["setup_ws_ns"]
        summary["librelane_hold_ws_ns"] = summary["hold_ws_ns"]
        summary["setup_ws_ns"], summary["hold_ws_ns"] = signoff["setup_ws_ns"], signoff["hold_ws_ns"]
        summary["timing"] = "flow/tools/signoff_sta.tcl (renamed netlist and SPEF)"
        summary["spef_unmatched"] = signoff["spef_unmatched"]
    corners = sorted(k.split("corner:", 1)[1] for k in m if k.startswith("timing__hold__ws__corner:"))
    summary["corners"] = {c: {"setup_ws_ns": m.get(f"timing__setup__ws__corner:{c}"),
                              "hold_ws_ns": m.get(f"timing__hold__ws__corner:{c}")} for c in corners}
    for check, pattern in (("setup", a.setup_corners), ("hold", a.hold_corners)):
        values = {c: v[f"{check}_ws_ns"] for c, v in summary["corners"].items()
                  if fnmatch.fnmatch(c, pattern) and v[f"{check}_ws_ns"] is not None}
        if values:      # on a tie (latch endpoints report exactly 0 everywhere) name the corner that limits in practice
            order = ("ss", "tt", "ff") if check == "setup" else ("ff", "tt", "ss")
            rank = lambda c: next((i for i, p in enumerate(order) if f"_{p}_" in f"_{c}"), len(order))
            worst = min(values, key=lambda c: (values[c], rank(c), c))
            summary[f"{check}_ws_all_corners_ns"], summary[f"{check}_worst_corner"] = values[worst], worst
    if a.synth_stat:
        stat = json.load(open(a.synth_stat))
        summary["unmapped_cells"] = sum(n for cell, n in stat["design"]["num_cells_by_type"].items()
                                        if cell.startswith("$") and cell not in stat["modules"])
    if a.config:
        written = json.load(open(a.config))
        resolved_path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(a.metrics))), "resolved.json")
        resolved = json.load(open(resolved_path)) if os.path.isfile(resolved_path) else {}
        summary["config_differences"] = sorted(k for k, v in written.items()
                                               if k != "meta" and not same(v, resolved.get(k)))
    reasons = []
    if a.config and summary["config_differences"]:
        reasons.append("the resolved configuration differs from the written one in "
                       + ", ".join(summary["config_differences"]))
    if set(corners) != CORNERS:
        reasons.append(f"the sign-off timing has the corners {', '.join(corners) or 'none'}, not the nine expected")
    if summary.get("librelane_timing_post_route") is False:
        reasons.append("no STAPostPNR step in the run: its per-corner slacks are pre-placement values")
    for c in corners:
        setup, hold = summary["corners"][c]["setup_ws_ns"], summary["corners"][c]["hold_ws_ns"]
        if fnmatch.fnmatch(c, a.setup_corners) and (setup is None or setup < 0):
            reasons.append(f"setup slack {setup} ns at {c}")
        if fnmatch.fnmatch(c, a.hold_corners) and (hold is None or hold < 0):
            reasons.append(f"hold slack {hold} ns at {c}")
    if summary.get("unclocked_register_pins"):
        reasons.append(f"{summary['unclocked_register_pins']} register or latch clock pins without a clock (every "
                       "sequential cell must be clocked by clk, through buffers and clock gates)")
    if summary.get("unmapped_cells"):
        reasons.append(f"{summary['unmapped_cells']} cells left unmapped by synthesis")
    if summary["drc_errors"] != 0:
        reasons.append(f"routing DRC errors: {summary['drc_errors']}")
    if summary["setup_ws_ns"] is None or summary["setup_ws_ns"] < 0:
        reasons.append(f"setup slack {summary['setup_ws_ns']} ns at {a.corner}")
    if summary["hold_ws_ns"] is None or summary["hold_ws_ns"] < 0:
        reasons.append(f"hold slack {summary['hold_ws_ns']} ns at {a.corner}")
    if summary.get("spef_unmatched"):
        reasons.append(f"{summary['spef_unmatched']} SPEF entries without a match in the sign-off timing")
    if summary["power_grid_violations"]:
        reasons.append(f"{summary['power_grid_violations']} power-grid violations (unconnected supply pins)")
    if summary["cells"] is None or summary["cells"] > a.cell_cap:
        reasons.append(f"{summary['cells']} standard cells, cap {a.cell_cap}")
    summary["pass"] = not reasons
    summary["reasons"] = reasons
    summary["hold_only_failure"] = bool(reasons) and all(r.startswith("hold slack") for r in reasons)

    print(f"cells {summary['cells']} (+ {taps} taps)  cell area {summary['cell_area_um2']} µm²  "
          f"die {summary['die_area_um2']} µm²  "
          f"setup {summary['setup_ws_ns']} ns  hold {summary['hold_ws_ns']} ns  drc {summary['drc_errors']}  "
          f"pdn {summary['power_grid_violations']}")
    print(f"every corner: setup {summary.get('setup_ws_all_corners_ns')} ns ({summary.get('setup_worst_corner')})  "
          f"hold {summary.get('hold_ws_all_corners_ns')} ns ({summary.get('hold_worst_corner')})")
    print("PASS" if summary["pass"] else "FAIL: " + "; ".join(reasons))
    if a.out:
        json.dump(summary, open(a.out, "w"), indent=1)
    raise SystemExit(0 if summary["pass"] else 1)


if __name__ == "__main__":
    main()
