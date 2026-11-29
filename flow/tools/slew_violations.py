#!/usr/bin/env python3
"""The slew violations on clock pins and macro pins of a hardened run, from LibreLane's sign-off timing at its nine
corners (OpenROAD.STAPostPNR, <corner>/checks.rpt: report_check_types -max_slew -violators). evaluate/report.py
reports them with every evaluation; they are never a reason to reject a layout (RULES.md, section 7).

A clock pin is the clock port of the design (CLOCK_PORT), or a pin that the liberty of its cell marks as a clock: the
clock pins of flip-flops and clock gates, the enable of latches, the clock of the SRAM22 macro. A macro pin is any pin
of an SRAM22 instance. The cells come from the run's final netlist, the liberties, the clock port and the macro
instances from its resolved configuration (LIB, CLOCK_PORT and MACROS).

Usage: slew_violations.py <run dir> [-o slew.json] [--worst 10]
Prints a summary. The JSON holds, per corner, the number of pins with a slew violation (all of them, clock pins, macro
pins); the number of clock pins and of macro pins with a violation at one corner or more; and the worst of these, each
at its worst corner: pin, cell, corner, slew and limit (ns), whether it is a clock pin and whether a macro pin.
"""
import argparse
import glob
import json
import os
import re

CORNER_DIR = "*-openroad-stapostpnr"
VIOLATION = re.compile(r"^(\S+)\s+([\d.]+)\s+([\d.]+)\s+(-[\d.]+) \(VIOLATED\)$")
CELL = re.compile(r'^\s*cell\s*\(\s*"?([^")\s]+)"?\s*\)')
PIN = re.compile(r'^\s*pin\s*\(\s*"?([^")\s]+)"?\s*\)')
CLOCK = re.compile(r'^\s*clock\s*:\s*"?true"?\s*;')
INSTANCE = re.compile(r"^\s*([A-Za-z_][\w$]*)\s+(\\\S+|[A-Za-z_][\w$]*)\s*\(", re.M)


def clock_pins(liberty):
    """{(cell, pin)} of the pins that a liberty file marks as clocks."""
    found, cell, pin = set(), None, None
    with open(liberty, errors="replace") as f:
        for line in f:
            if m := CELL.match(line):
                cell, pin = m.group(1), None
            elif m := PIN.match(line):
                pin = m.group(1)
            elif CLOCK.match(line) and cell and pin:
                found.add((cell, pin))
    return found


def slew_section(report):
    """[(pin, limit, slew, slack)] of the max-slew violations in a checks.rpt of OpenSTA."""
    rows, inside = [], False
    with open(report, errors="replace") as f:
        for line in f:
            line = line.rstrip("\n")
            if line == "max slew":
                inside = True
            elif inside and (line.startswith("max ") or line.startswith("=")):
                break
            elif inside and (m := VIOLATION.match(line)):
                rows.append((m.group(1), float(m.group(2)), float(m.group(3)), float(m.group(4))))
    return rows


def first_lib(entry):
    """One liberty of a LIB-like {corner pattern: [paths]} (the clock attribute is the same at every corner)."""
    paths = [p for corner in sorted(entry or {}) for p in entry[corner]]
    return paths[0] if paths else None


def slew_violations(run, worst=10):
    """The summary of a run (see the module's description), or None when the run has no per-corner sign-off timing."""
    reports = sorted(glob.glob(os.path.join(glob.escape(run), CORNER_DIR, "*", "checks.rpt")))
    resolved_path = os.path.join(run, "resolved.json")
    if not reports or not os.path.isfile(resolved_path):
        return None
    resolved = json.load(open(resolved_path))
    macros = {instance: cell for cell, macro in (resolved.get("MACROS") or {}).items()
              for instance in (macro.get("instances") or {})}
    libraries = [first_lib(resolved.get("LIB"))] + [first_lib(m.get("lib")) for m in
                                                     (resolved.get("MACROS") or {}).values()]
    clocks = set().union(*(clock_pins(lib) for lib in libraries if lib))
    ports = resolved.get("CLOCK_PORT") or []
    clocks |= {("port", port) for port in ([ports] if isinstance(ports, str) else ports)}   # the design's clock port
    corners = {os.path.basename(os.path.dirname(r)): slew_section(r) for r in reports}
    instances = {pin.rsplit("/", 1)[0] for rows in corners.values() for pin, *_ in rows if "/" in pin} - set(macros)
    cells = dict(macros)
    netlist = os.path.join(run, "final", "nl", f"{resolved.get('DESIGN_NAME', 'neat_decoder')}.nl.v")
    if instances and os.path.isfile(netlist):
        with open(netlist, errors="replace") as f:
            for m in INSTANCE.finditer(f.read()):
                name = m.group(2).lstrip("\\")
                if name in instances:
                    cells[name] = m.group(1)
    summary, flagged = {"corners": {}}, {}
    for corner, rows in sorted(corners.items()):
        counts = {"pins": len(rows), "clock_pins": 0, "macro_pins": 0}
        for pin, limit, slew, slack in rows:
            instance, port = pin.rsplit("/", 1) if "/" in pin else (None, pin)               # a pin or a port
            cell = "port" if instance is None else cells.get(instance)
            clock, macro = (cell, port) in clocks, instance in macros
            counts["clock_pins"] += clock
            counts["macro_pins"] += macro
            if (clock or macro) and (pin not in flagged or slack < flagged[pin]["slack_ns"]):
                flagged[pin] = {"pin": pin, "cell": cell, "corner": corner, "slew_ns": slew,
                                "limit_ns": limit, "slack_ns": slack, "clock": clock, "macro": macro}
        summary["corners"][corner] = counts
    summary["clock_pins"] = sum(f["clock"] for f in flagged.values())
    summary["macro_pins"] = sum(f["macro"] for f in flagged.values())
    summary["worst"] = sorted(flagged.values(), key=lambda f: (f["slack_ns"], f["pin"]))[:worst]
    return summary


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("run", help="the run dir of a hardening (runs/accepted)")
    ap.add_argument("-o", "--out", default=None, help="the violations as JSON")
    ap.add_argument("--worst", type=int, default=10, help="how many of the worst pins to list (default 10)")
    a = ap.parse_args()
    summary = slew_violations(a.run, a.worst)
    if summary is None:
        raise SystemExit(f"{a.run}: no sign-off timing per corner (OpenROAD.STAPostPNR) or no resolved.json")
    if a.out:
        json.dump(summary, open(a.out, "w"), indent=1)
    print(f"slew violations on clock pins: {summary['clock_pins']}, on macro pins: {summary['macro_pins']} "
          "(pins with a violation at one corner or more)")
    for corner, counts in summary["corners"].items():
        print(f"  {corner}: {counts['pins']} pins, {counts['clock_pins']} clock pins, {counts['macro_pins']} macro "
              "pins")
    for f in summary["worst"]:
        print(f"  {f['pin']} ({f['cell']}) at {f['corner']}: slew {f['slew_ns']:.3f} ns, limit {f['limit_ns']:.3f} ns")


if __name__ == "__main__":
    main()
