#!/usr/bin/env python3
"""The SRAM22 macro instances of a submission in its LibreLane configuration (flow/tools/make_config.py).

add_macros(config, macros_dir, cell, instances, synthesis_only, std_area, utilisation) adds to the configuration
dictionary the MACROS section (GDS, LEF, blackbox, one timing liberty per corner present: tt, ss, ff, instance
locations), the power-grid hooks (flow/pdn_cfg_sram22.tcl connects the macros' supply pins) and, unless synthesis_only,
an absolute floorplan: the macros stand in a column on the left of the core, HALO µm apart and from the edge, and the
core is about square, its standard-cell region to the right of the column being the synthesis area divided by the
declared utilisation. At most four instances (RULES.md, section 2).
"""
import math
import re
from pathlib import Path

HALO = 20.0              # µm between the macros, the core edge and the standard cells
MARGIN = 20.0            # µm from the core to the die edge
MAX_INSTANCES = 4
CORNERS = ("tt_025C_1v80", "ss_100C_1v60", "ff_n40C_1v95")


def lef_size(lef):
    """Width and height of the macro, from the SIZE statement of its LEF."""
    m = re.search(r"\bSIZE\s+([\d.]+)\s+BY\s+([\d.]+)", Path(lef).read_text())
    if not m:
        raise SystemExit(f"no SIZE statement in {lef}")
    return float(m.group(1)), float(m.group(2))


def add_macros(config, macros_dir, cell, instances, synthesis_only=False, std_area=None, utilisation=None):
    """Add the macros to the configuration dictionary; returns a one-line description."""
    if len(instances) > MAX_INSTANCES:
        raise SystemExit(f"at most {MAX_INSTANCES} macro instances")
    mdir = Path(macros_dir).resolve() / cell
    width, height = lef_size(mdir / f"{cell}.lef")
    libs = {f"*_{c}": [str(mdir / f"{cell}_{c}.lib")] for c in CORNERS if (mdir / f"{cell}_{c}.lib").is_file()}
    if not libs:
        raise SystemExit(f"no timing liberty in {mdir}")
    placed = {inst: {"location": [float(f"{MARGIN + HALO:.2f}"), float(f"{MARGIN + HALO + i * (height + HALO):.2f}")],
                     "orientation": "N"} for i, inst in enumerate(instances)}
    config["MACROS"] = {cell: {"instances": placed, "gds": [str(mdir / f"{cell}.gds")],
                               "lef": [str(mdir / f"{cell}.lef")], "vh": [str(mdir / f"{cell}.bb.v")],
                               "lib": libs}}            # one liberty per corner: the macro is timed at each
    config.update({
        "VDD_NETS": ["VPWR"], "GND_NETS": ["VGND"],
        "PDN_MACRO_CONNECTIONS": [f"{inst} VPWR VGND vdd vss" for inst in instances],
        "PDN_CFG": str(Path(macros_dir).resolve().parent / "pdn_cfg_sram22.tcl"),
        "PDN_MULTILAYER": True, "PDN_VPITCH": 80, "PDN_HPITCH": 80, "PDN_VSPACING": 15, "PDN_HSPACING": 15,
        "ERROR_ON_PDN_VIOLATIONS": False,          # checked by flow/tools/check_metrics.py (reason in harden.json)
        "RT_MAX_LAYER": "met5", "GPL_CELL_PADDING": 2, "DPL_CELL_PADDING": 2,
    })
    config.pop("FP_SIZING", None)
    config.pop("FP_CORE_UTIL", None)
    if synthesis_only:
        return f"{len(instances)} x {cell} ({width} x {height} µm)"
    if std_area is None or utilisation is None:
        raise SystemExit("the standard-cell area and the utilisation are needed for the floorplan")
    column_w = width + 2 * HALO
    column_h = len(instances) * (height + HALO) + HALO
    std_area = std_area / (utilisation / 100.0)
    core_h = max(column_h, math.sqrt(std_area + column_w * column_h))     # about square, at least the macro column
    core_w = column_w + std_area / core_h
    die_w = math.ceil((core_w + 2 * MARGIN) / 10.0) * 10
    die_h = math.ceil((core_h + 2 * MARGIN) / 10.0) * 10
    config.update({"FP_SIZING": "absolute", "DIE_AREA": [0, 0, die_w, die_h],
                   "CORE_AREA": [round(MARGIN), round(MARGIN), round(die_w - MARGIN), round(die_h - MARGIN)]})
    return f"{len(instances)} x {cell} ({width} x {height} µm), die {die_w} x {die_h} µm"
