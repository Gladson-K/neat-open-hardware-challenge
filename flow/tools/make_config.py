#!/usr/bin/env python3
"""Write the LibreLane configuration of one hardening attempt (flow/harden.sh): flow/config.template.yaml with its null
fields filled in from submission.json (through evaluate/subm.py, which checks it) and from the attempt, the SRAM22
macros added (flow/tools/macro_config.py). The configuration is built as a dictionary and written as JSON, with the
meta version of a YAML configuration: no text of a submission becomes part of the file's syntax. Runs with the Python of
LibreLane's Nix environment, which reads the YAML template as LibreLane reads YAML (the core schema of YAML 1.2).

Usage: make_config.py <out.json> --submission <submission.json> --session <session> --util U --density D
                      --hold-margin NS --drt-threads N [--synthesis-only] [--std-area A] [--extra <fragment.yaml>]
--extra merges a YAML fragment into the configuration: experiments only, never in an official run.
"""
import argparse
import json
import sys
from pathlib import Path

import yaml

try:
    from yamlcore import CoreLoader as Loader          # LibreLane's YAML schema
except ImportError:
    Loader = yaml.SafeLoader

FLOW = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(FLOW.parent / "evaluate"))
sys.path.insert(0, str(FLOW / "tools"))
import subm  # noqa: E402
from macro_config import add_macros  # noqa: E402

FILLED = {"VERILOG_FILES", "VERILOG_INCLUDE_DIRS", "CLOCK_PERIOD", "PNR_SDC_FILE", "SIGNOFF_SDC_FILE",
          "SYNTH_EXCLUDED_CELL_FILE", "DRT_THREADS", "FP_CORE_UTIL", "PL_TARGET_DENSITY_PCT"}


def load_yaml(path):
    with open(path, encoding="utf-8") as f:
        return yaml.load(f, Loader=Loader)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("out", help="the configuration to write (JSON)")
    ap.add_argument("--submission", required=True, help="the submission.json")
    ap.add_argument("--session", required=True, help="the session whose rtl/gen/<session> is the include directory")
    ap.add_argument("--util", type=int, required=True, help="the core utilisation in per cent")
    ap.add_argument("--density", type=int, required=True, help="the placement density in per cent")
    ap.add_argument("--hold-margin", type=float, required=True, help="the hold margin of the repair after global "
                    "routing, in ns")
    ap.add_argument("--drt-threads", type=int, required=True, help="the threads of the detailed router")
    ap.add_argument("--synthesis-only", action="store_true", help="a configuration that stops after synthesis")
    ap.add_argument("--std-area", type=float, default=None,
                    help="the standard-cell area after synthesis in µm², for the floorplan of a design with macros")
    ap.add_argument("--extra", default=None, help="a YAML fragment merged into the configuration (experiments only)")
    a = ap.parse_args()

    path = Path(a.submission).absolute()
    if a.session not in subm.SESSIONS:
        sys.exit(f"unknown session {a.session}")
    try:
        fields = subm.validate(subm.load(path), path.parent)
    except subm.Refused as error:
        sys.exit(f"{path}: the submission is refused:\n{error}")
    config = load_yaml(FLOW / "config.template.yaml")
    empty = {key for key, value in config.items() if value is None}
    if empty != FILLED:
        sys.exit(f"config.template.yaml: the fields to fill are {sorted(empty)}, expected {sorted(FILLED)}")
    clock = float(f"{fields['clock_ns']:g}")            # the period the testbench simulates (evaluate/subm.py)
    sdc = str(FLOW / "neat_decoder.sdc")
    config.update({
        "VERILOG_FILES": fields["rtl"],
        "VERILOG_INCLUDE_DIRS": [str(path.parent / subm.INCLUDE_DIR.format(session=a.session))],
        "CLOCK_PERIOD": int(clock) if clock.is_integer() else clock,
        "PNR_SDC_FILE": sdc, "SIGNOFF_SDC_FILE": sdc,
        "SYNTH_EXCLUDED_CELL_FILE": str(FLOW / "sky130_hd_no_synth_drive1.cells"),
        "DRT_THREADS": a.drt_threads,
        "FP_CORE_UTIL": a.util, "PL_TARGET_DENSITY_PCT": a.density,
        "GRT_RESIZER_HOLD_SLACK_MARGIN": a.hold_margin,
    })
    if a.extra:                                           # experiments only
        config.update(load_yaml(a.extra) or {})
    note = ""
    if fields["macro_instances"]:
        note = ": " + add_macros(config, FLOW / "macros", fields["macro_cell"], fields["macro_instances"],
                                 a.synthesis_only, a.std_area, a.util)
    config["meta"] = {"version": 2}                      # as a YAML configuration (a JSON one defaults to version 1)
    with open(a.out, "w", encoding="utf-8") as f:
        json.dump(config, f, indent=1)
        f.write("\n")
    print(f"{a.out}{note}")


if __name__ == "__main__":
    main()
