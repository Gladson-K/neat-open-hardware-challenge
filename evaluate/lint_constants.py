#!/usr/bin/env python3
"""Flag what the committee should inspect in the Verilog files of a submission outside rtl/gen/ (RULES.md, section 8,
step 1).

Usage: lint_constants.py <submission.json>
Reads every Verilog file under rtl/ except the generated directories (rtl/gen/), plus any file of the "rtl" list outside
rtl/. Trained parameters belong in rtl/gen/ only, and the RTL that is simulated for the score must be the RTL that is
hardened. Flags (FLAG) are reported for:
  * literals with more than 64 significant bits (a wide zero, one or all-ones, such as 96'd0, is not a table),
  * more than 300 numeric literals in a file, signed ones included, outside index brackets (the baselines have about
    100),
  * more than 16 assignments of a constant to an array element (t[3] = -60;),
  * case statements with more than 16 arms labelled by constants,
  * concatenations of more than 64 constants, signed ones included,
  * simulation-only constructs ($random, $urandom, translate_off / synthesis off pragmas; the system tasks that read
    or write files are refused by evaluate/subm.py, before the lint runs),
  * hierarchical references (tb_neat.overruns): the design could read or write the testbench,
  * code that depends on SYNTHESIS, YOSYS, __ICARUS__, VERILATOR or a macro of the testbench (`ifdef, `ifndef,
    `elsif): code that only the simulation sees,
  * `include of files other than the generated neat_config.vh and neat_weights.vh.
The generated include files of rtl/gen/ are read for simulation-only constructs too. Notes (note) are reported for code
that depends on NEAT_SYNTH or the other defines of the synthesis (defined for synthesis only): the committee checks that
both branches are equivalent. The lint itself never rejects a submission.
"""
import argparse
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import subm  # noqa: E402

BASED = r"(?:\d+\s*)?'[sS]?[bBoOdDhH]\s*[0-9a-fA-FxXzZ?_]+"
CONST = rf"(?:-\s*)?(?:{BASED}|\d[\d_]*)"
LITERAL = re.compile(rf"{BASED}|\b\d[\d_]*(?:\.\d+)?\b")
WIDE_LITERAL = re.compile(r"\b(\d+)'[sS]?([bBoOdDhH])\s*([0-9a-fA-F_xXzZ?]+)")
BASES = {"b": 2, "o": 8, "d": 10, "h": 16}
BRACKETS = re.compile(r"\[[^\[\]]*\]")
ARRAY_CONSTANT = re.compile(rf"\b[A-Za-z_]\w*\s*(?:\[\s*{CONST}\s*\]\s*)+(?:<=|=)\s*{CONST}\s*;")
CASE_BLOCK = re.compile(r"\bcase[xz]?\b(.*?)\bendcase\b", re.S)
CASE_ARM = re.compile(rf"^\s*{CONST}(?:\s*,\s*{CONST})*\s*:", re.M)
CONCAT = re.compile(r"\{([^{}]*)\}")
SIM_ONLY = re.compile(r"\$(random|urandom)\b")
PRAGMA = re.compile(r"(translate_off|synthesis\s+off|pragma\s+synthesis_off)", re.I)
INCLUDE = re.compile(r"`include\s+\"([^\"]+)\"")
HIERARCHICAL = re.compile(r"(?:\$root|\b[A-Za-z_]\w*)(?:\s*\[[^\]]*\])?\s*\.\s*[A-Za-z_]\w*")
TB_MACROS = ("SYNTHESIS", "YOSYS", "__ICARUS__", "VERILATOR", "CLK_PERIOD_NS", "BIN_NS", "N_BINS", "MAX_TOKENS",
             "RESET_CYCLES", "LOAD_CYCLES", "RELEASE_CYCLES", "TIMEOUT_BINS", "STREAM_HEX", "OUT_FILE", "LOAD_HEX",
             "SDF_ANNOTATE", "PROGRESS", "DUMP_PATH", "DUMP_LEVEL", "DUMP_MODULE", "FUNCTIONAL", "UNIT_DELAY")
CONDITIONAL = re.compile(r"`(?:ifn?def|elsif)\s+(\w+)")
SYNTH_DEFINES = re.compile(r"NEAT_SYNTH|__librelane__|__pnr__|PDK_\w+|SCL_\w+")
GENERATED_INCLUDES = {"neat_config.vh", "neat_weights.vh"}
MAX_LITERALS, MAX_ARRAY_CONSTANTS, MAX_CASE_ARMS, MAX_CONCAT = 300, 16, 16, 64


def code_of(text, strings=True):
    """The text without its comments, read in one pass with its strings and escaped identifiers, as evaluate/subm.py
    reads them (a // inside a string hides nothing; a line comment ends at a carriage return too): a comment becomes a
    space, and a string stays, or becomes "" without strings."""
    def keep(match):
        if match.lastgroup == "comment":
            return " "
        return '""' if match.lastgroup == "string" and not strings else match.group()
    return subm.SOURCE.sub(keep, text)


def is_table(width, base, digits):
    """A literal is a constant table when its value needs more than 64 bits and is not all ones."""
    digits = digits.replace("_", "")
    if width <= 64:
        return False
    if re.search(r"[xXzZ?]", digits):
        return True
    try:
        value = int(digits, BASES[base.lower()])
    except ValueError:
        return True
    return value.bit_length() > 64 and value != (1 << width) - 1


def inspect(text):
    flags, notes = [], []
    if PRAGMA.search(text):
        flags.append("a translate_off / synthesis off pragma")
    others = sorted({m.group(1) for m in INCLUDE.finditer(code_of(text))} - GENERATED_INCLUDES)
    code = code_of(text, strings=False)
    wide = [m.group(0) for m in WIDE_LITERAL.finditer(code) if is_table(int(m.group(1)), m.group(2), m.group(3))]
    if wide:
        flags.append(f"{len(wide)} literal(s) with more than 64 significant bits, e.g. {wide[0][:40]}")
    literals = len(LITERAL.findall(BRACKETS.sub(" ", code)))
    if literals > MAX_LITERALS:
        flags.append(f"{literals} numeric literals outside index brackets")
    array_constants = len(ARRAY_CONSTANT.findall(code))
    if array_constants > MAX_ARRAY_CONSTANTS:
        flags.append(f"{array_constants} assignments of a constant to an array element")
    for block in CASE_BLOCK.finditer(code):
        arms = len(CASE_ARM.findall(block.group(1)))
        if arms > MAX_CASE_ARMS:
            line = code[:block.start()].count("\n") + 1
            flags.append(f"a case statement with {arms} constant arms (line {line})")
    for concat in CONCAT.finditer(code):
        items = [x.strip() for x in concat.group(1).split(",")]
        if len(items) > MAX_CONCAT and all(re.fullmatch(CONST, x) for x in items if x):
            flags.append(f"a concatenation of {len(items)} constants")
    calls = sorted({m.group(1) for m in SIM_ONLY.finditer(code)})
    if calls:
        flags.append("simulation-only system tasks: " + ", ".join("$" + c for c in calls))
    references = sorted({re.sub(r"\s+", "", m.group(0)) for m in HIERARCHICAL.finditer(code)})
    if references:
        flags.append("hierarchical references: " + ", ".join(references[:5]) + (" ..." if len(references) > 5 else ""))
    macros = [m.group(1) for m in CONDITIONAL.finditer(code)]
    simulation = sorted({m for m in macros if m in TB_MACROS})
    if simulation:
        flags.append("code that depends on " + ", ".join(simulation) + " (only the simulation sees one branch)")
    if others:
        flags.append("includes of other files: " + ", ".join(others))
    if any(SYNTH_DEFINES.fullmatch(m) for m in macros):
        notes.append("code that depends on NEAT_SYNTH (check that both branches are equivalent)")
    return flags, notes


def inspect_generated(text):
    """A generated include file holds constants: flag simulation-only constructs."""
    calls = sorted({m.group(1) for m in SIM_ONLY.finditer(code_of(text, strings=False))})
    return ["simulation-only system tasks in a generated file: " + ", ".join("$" + c for c in calls)] if calls else []


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("submission", type=Path, help="the submission.json")
    submission = ap.parse_args().submission.absolute()
    base = submission.parent
    try:
        fields = subm.validate(subm.load(submission), base)
    except subm.Refused as error:
        sys.exit(f"{submission}: {error}")
    files = {p for p in (base / "rtl").rglob("*") if p.suffix in (".v", ".sv", ".vh", ".svh") and p.is_file()}
    files = {p for p in files if not p.relative_to(base).as_posix().startswith("rtl/gen/")}
    files |= {Path(f) for f in fields["rtl"]}
    flagged = 0
    for path in sorted(files):
        rel = path.relative_to(base)
        flags, notes = inspect(path.read_text(errors="ignore"))
        if flags:
            flagged += 1
            print(f"FLAG {rel}: " + "; ".join(flags + notes))
        elif notes:
            print(f"note {rel}: " + "; ".join(notes))
        else:
            print(f"ok   {rel}")
    for path in sorted((base / "rtl" / "gen").glob("*/*")):
        if path.suffix in (".v", ".sv", ".vh", ".svh") and path.is_file():
            flags = inspect_generated(path.read_text(errors="ignore"))
            if flags:
                flagged += 1
                print(f"FLAG {path.relative_to(base)}: " + "; ".join(flags))
    print("nothing to inspect in the architecture files" if not flagged else f"{flagged} file(s) to inspect")


if __name__ == "__main__":
    main()
