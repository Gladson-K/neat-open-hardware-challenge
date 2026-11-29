#!/usr/bin/env python3
"""Count the integrated clock gates of a netlist whose clock pin is not connected (flow/harden.sh).

The OpenROAD of LibreLane 3.0.16 (dcf3613) can leave a clock gate's CLK pin unconnected in clock-tree synthesis when
many clock gates hang on one clock net (OpenROAD issue #9816, fixed upstream after that version): the register bank or
latch row behind the gate is then never clocked. LibreLane's disconnected-pins check stops such a run, but only after
detailed routing. flow/harden.sh then repeats the attempt with the gates placed and fixed before clock-tree synthesis
(flow/tools/firm_clock_gates.tcl).

Usage: check_clock_gates.py <netlist.v>
Prints the number of clock gates (sky130 dlclkp and sdlclkp) and of those without a clock; exit status 1 when any has
none.
"""
import argparse
import re

GATE = re.compile(r"\bsky130_fd_sc_\w+__s?dlclkp_\d+\s+(\\\S+|\w+)\s*\((.*?)\)\s*;", re.S)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("netlist", help="a netlist after clock-tree synthesis")
    text = re.sub(r"//[^\n]*", "", open(ap.parse_args().netlist, errors="replace").read())
    gates, lost = 0, []
    for m in GATE.finditer(text):
        gates += 1
        pins = dict(re.findall(r"\.(\w+)\s*\(\s*([^()]*?)\s*\)", m.group(2)))
        if not pins.get("CLK"):
            lost.append(m.group(1))
    print(f"{gates} clock gates, {len(lost)} without a clock" + (f": {', '.join(lost[:5])}" if lost else ""))
    raise SystemExit(1 if lost else 0)


if __name__ == "__main__":
    main()
