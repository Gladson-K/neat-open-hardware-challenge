#!/usr/bin/env python3
"""Check a submission and describe it to the scripts of tb/, flow/ and evaluate/: every script reads submission.json
through this file, which checks every field before any value is used (RULES.md, section 6).

The forms are those of USAGE below. The first prints shell assignments for eval: RTL_FILES (a bash array of absolute
paths), INCDIR (rtl/gen/<session> of the submission), CLK_NS, TOP (always neat_decoder), UTIL (the declared utilisation
in per cent; 20 when none is declared), MACRO_CELL and MACRO_INSTANCES (the SRAM22 instances, if any), after checking
the Verilog files it hands out: the architecture files and the session's generated files (rtl_problems).
--check validates the whole submission: submission.json with its pipeline commands and the read-out constants of the
sessions, the Verilog files and the tree: no symbolic link under rtl/, and rtl/gen/ holds only the session
directories, each with regular files only and no `include. A licence file or a description missing at the top level
is a warning ("needed before you submit"), and with --submitted (evaluate/submit.sh, on a team's repository) a
refusal. --check-generated checks what a pipeline produced (evaluate/regenerate.sh): the tree, its files as Verilog
files, and the read-out constants. --pipeline prints TRAIN_CMD and GEN_CMD. --copy copies what the evaluation uses
and keeps of a submission (KEPT_DIRS and KEPT_FILES: pipeline/, rtl/, submission.json, the description README.md or
a PDF, and the licence file; and the pictures that README.md shows, pictures()) to a new directory, as cp -a does;
with --without-generated, rtl/gen/ is left out (the copy of evaluate/regenerate.sh). --check warns about a picture
that README.md shows but that is not kept.
evaluate/submit.sh evaluates such a copy and stores it in submissions/<id>/.
A refused submission gets a message and exit status 2.

The rules checked: submission.json holds only known fields, at its top level and in the objects with a fixed set of
fields (pipeline, sessions, each session, affine, macros), and a misspelt field is refused with the closest known name;
team and design (names in the tables: one line of at most 80 characters each) are required, members (a list of
names) and contact are optional; the include directory is always rtl/gen/<session>, and it holds the configuration
image neat_weights.hex, empty for a design with nothing to configure; every rtl entry is a plain relative .v or .sv
path in rtl/, outside rtl/gen/, that resolves to a regular file without a symbolic link; the only macro cell is
sram22_2048x32m8w8, with at most four instances whose names are plain identifiers; the clock period is a positive
number, and the utilisation, when declared, a whole number from 5 to 80; the Verilog files (every file with a Verilog
suffix under rtl/ outside rtl/gen/, every generated file) do not read or write other files and run no command:
no such system task, no `include of anything but a plain relative path of a Verilog file, no import of C functions, no
macro construct that could build these from pieces, no backtick inside an escaped identifier, and no control character
other than tab and line ends (rtl_problems).
"""
import argparse
import difflib
import fnmatch
import glob
import json
import math
import os
import posixpath
import re
import shlex
import shutil
import stat
import sys
import urllib.parse
from pathlib import Path

USAGE = """%(prog)s <submission.json> [session]
       %(prog)s --check <submission dir> [--sessions "s1 s2 s3"] [--submitted]
       %(prog)s --check-generated <submission dir> [--sessions "s1 s2 s3"]
       %(prog)s --pipeline <submission.json>
       %(prog)s --copy <submission dir> <new dir> [--without-generated]"""
FIELDS = ("team", "members", "contact", "design", "category", "rtl", "clock_period_ns", "utilisation_pct", "macros",
          "sessions", "pipeline", "notes")
MAX_DESIGN = 80                # characters of the design name, of the team name and of a member's name: table cells
TOP = "neat_decoder"           # the testbench and the flow instantiate this module name
DEFAULT_UTIL = 20              # RULES.md, section 7: the fallback utilisation
SESSIONS = ("indy_20160622_01", "indy_20160630_01", "indy_20170131_02")
INCLUDE_DIR = "rtl/gen/{session}"
IMAGE = "neat_weights.hex"             # the configuration image of a session, in its include directory
MACRO_CELL = "sram22_2048x32m8w8"
MAX_MACROS = 4
RTL_FILE = re.compile(r"[A-Za-z0-9_][A-Za-z0-9_./-]*\.(v|sv)")
INSTANCE = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
KEPT_DIRS = ("pipeline", "rtl")        # what the evaluation uses and keeps of a submission (RULES.md, section 8) ...
KEPT_FILES = ("submission.json", "README.md", "*.pdf", "LICEN[CS]E*", "COPYING*")       # ... and at its top level
NEEDED = {"a licence file (LICENSE*, LICENCE* or COPYING*)": ("LICEN[CS]E*", "COPYING*"),     # at the top level
          "a description (README.md or a PDF)": ("README.md", "*.pdf")}
PICTURE_SUFFIXES = (".png", ".jpg", ".jpeg", ".gif", ".svg", ".webp")   # the pictures that README.md shows ...
MAX_PICTURES_MB = 10                                                     # ... are kept up to this size in all
STORED = ("evaluation", "EVALUATION.md")       # what evaluate/submit.sh adds to the stored copy: no picture goes there
PICTURE_LINK = re.compile(r"!\[[^\]\n]*\]\(\s*<?([^\s)>]+)"                     # Markdown: ![text](path "title")
                          r"|<img\b[^>]*?\bsrc\s*=\s*[\"']([^\"']+)[\"']"         # HTML: <img src="path">
                          r"|^ {0,3}\[[^\]\n]+\]:[ \t]*<?([^\s>]+)",              # a link definition: [label]: path
                          re.IGNORECASE | re.MULTILINE)
VERILOG = (".v", ".sv", ".vh", ".svh")
# the system tasks and functions that read or write files or run commands: IEEE 1364-2005 (17.2, 18, annex C), IEEE
# 1800-2017 (21.3 to 21.7, annex D) and those that Icarus Verilog 14 and Yosys 0.62 add ($system of other simulators)
FILE_TASKS = frozenset("""
    fopen fopenr fopenw fopena fclose fflush feof ferror fgetc fgets fread fscanf fseek ftell rewind ungetc
    readmemb readmemh readmempath sdf_annotate table_model input restart ivlh_file_open ivlh_read ivlh_readline
    fdisplay fdisplayb fdisplayh fdisplayo fwrite fwriteb fwriteh fwriteo fstrobe fstrobeb fstrobeh fstrobeo fmonitor
    fmonitorb fmonitorh fmonitoro fputc writememb writememh ivlh_write ivlh_writeline log nolog key nokey save incsave
    dumpfile dumpvars dumpon dumpoff dumpall dumplimit dumpflush dumpports dumpportson dumpportsoff dumpportsall
    dumpportslimit dumpportsflush system
""".split())
CONTROL = re.compile(r"\r(?!\n)|[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]")    # every control character but tab and line ends
SOURCE = re.compile(r"""(?P<comment>//[^\r\n]*|/\*.*?(?:\*/|\Z))
                      | (?P<operator>`(?:`|"|\\`"))           # the macro operators `` `" `\`"
                      | (?P<string>"(?:\\.|[^"\\\n])*"?)      # a backslash continues it on the next line
                      | (?P<escaped>\\\S+)                    # an escaped identifier, to the next ASCII white space
                      """, re.S | re.X | re.A)
SYSTEM_NAME = re.compile(r"(?<![A-Za-z0-9_$])\$([A-Za-z0-9_$]+)")
INCLUDE = re.compile(r"`include\b[ \t]*(\"\")?")
GLUED_BEFORE = re.compile(r"[A-Za-z0-9_$]`[A-Za-z_]")
MACRO_CALL = re.compile(r"`[A-Za-z_][A-Za-z0-9_$]*\s*\(")
GLUED_AFTER = re.compile(r"[A-Za-z0-9_$`]")


class Refused(Exception):
    """The submission breaks a rule of submission.json or of its layout."""


def number(value):
    return isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value)


def whole_number(value):
    return isinstance(value, int) and not isinstance(value, bool)


def plain_file(base, rel):
    """True when base/rel is a regular file reached without a symbolic link below base."""
    path = Path(base)
    for part in Path(rel).parts:
        path = path / part
        if path.is_symlink():
            return False
    return stat.S_ISREG(os.lstat(path).st_mode) if path.exists() else False


def load(path):
    """submission.json as a dictionary; refused when it is not a regular file holding a JSON object."""
    path = Path(path)
    if not os.path.lexists(path):
        raise Refused(f"{path} does not exist")
    if path.is_symlink() or not path.is_file():
        raise Refused(f"{path} is not a regular file")
    try:
        with open(path, encoding="utf-8") as f:
            sub = json.load(f)
    except (OSError, ValueError) as error:
        raise Refused(f"{path} is not valid JSON ({error})")
    if not isinstance(sub, dict):
        raise Refused(f"{path} does not hold a JSON object")
    return sub


def unknown_fields(value, known, where):
    """A message for every field of the object value that is not in known, with the closest known name."""
    messages = []
    for name in value:
        if name not in known:
            close = difflib.get_close_matches(name, known, n=1)
            hint = f': did you mean "{close[0]}"?' if close else f" (known fields: {', '.join(known)})"
            messages.append(f'{where}unknown field "{name}"{hint}')
    return messages


def validate(sub, base):
    """Check the fields of submission.json, but for the values of pipeline and affine (pipeline() and affine()); returns
    those that the scripts use as {name: value}."""
    problems = unknown_fields(sub, FIELDS, "")
    team, design = sub.get("team"), sub.get("design")
    if not (isinstance(team, str) and team.strip() and team.isprintable() and len(team) <= MAX_DESIGN):
        problems.append(f"team must be the name of the team: one line of at most {MAX_DESIGN} characters")
    if not (isinstance(design, str) and design.strip() and design.isprintable() and len(design) <= MAX_DESIGN):
        length = f" (now {len(design)})" if isinstance(design, str) and len(design) > MAX_DESIGN else ""
        problems.append(f"design is the short name shown in the tables: one line of at most {MAX_DESIGN} characters"
                        f"{length}; longer text belongs in notes and in the description")
    if "members" in sub and not (isinstance(sub["members"], list) and
                                 all(isinstance(m, str) and m.strip() and m.isprintable() and len(m) <= MAX_DESIGN
                                     for m in sub["members"])):
        problems.append(f"members, when given, must be a list of names: one line of at most {MAX_DESIGN} characters "
                        "each")
    for key in ("contact", "category", "notes"):
        if key in sub and not isinstance(sub[key], str):
            problems.append(f"{key} must be a string")
    rtl = sub.get("rtl")
    if not (isinstance(rtl, list) and rtl and all(isinstance(f, str) for f in rtl)):
        problems.append("rtl must be a non-empty list of file names")
        rtl = []
    for f in rtl:
        if not RTL_FILE.fullmatch(f) or ".." in f:
            problems.append(f"rtl entry {f!r}: a relative path of letters, digits and _ . / - ending in .v or .sv, "
                            "without '..'")
        elif not os.path.normpath(f).startswith("rtl/"):
            problems.append(f"rtl entry {f!r}: the architecture files lie in rtl/, which the evaluation keeps")
        elif os.path.normpath(f).startswith("rtl/gen/"):
            problems.append(f"rtl entry {f!r}: rtl/gen/ holds the generated files of the sessions, not architecture "
                            "files")
        elif not os.path.lexists(Path(base, f)):
            problems.append(f"rtl entry {f!r}: the file does not exist")
        elif not plain_file(base, f):
            problems.append(f"rtl entry {f!r}: not a regular file of the submission (symbolic links are not allowed)")
    if len(set(rtl)) != len(rtl):
        problems.append("rtl lists a file twice")
    clock = sub.get("clock_period_ns")
    if clock is None:
        problems.append("clock_period_ns is missing")
    elif not (number(clock) and clock > 0):
        problems.append(f"clock_period_ns must be a positive number, not {clock!r}")
    util = sub.get("utilisation_pct", DEFAULT_UTIL)
    if not (whole_number(util) and 5 <= util <= 80):
        problems.append(f"utilisation_pct must be a whole number from 5 to 80, not {util!r}; without the field the "
                        f"utilisation is {DEFAULT_UTIL} %")
        util = DEFAULT_UTIL
    macros = sub.get("macros", {})
    instances = []
    if not isinstance(macros, dict):
        problems.append("macros must be an object {\"sram22_2048x32m8w8\": [instance names]}")
    else:
        problems += unknown_fields(macros, (MACRO_CELL,), "macros: ")
        names = macros.get(MACRO_CELL, [])
        if not (isinstance(names, list) and all(isinstance(n, str) and INSTANCE.fullmatch(n) for n in names)):
            problems.append("macros: the instance names must be plain identifiers (letters, digits and _)")
        else:
            instances = names
    if len(instances) > MAX_MACROS or len(set(instances)) != len(instances):
        problems.append(f"macros: at most {MAX_MACROS} instances, each named once")
    sessions = sub.get("sessions", {})
    if not isinstance(sessions, dict):
        problems.append("sessions must be an object {session: {\"affine\": ...}}")
    else:
        problems += unknown_fields(sessions, SESSIONS, "sessions: ")
        for name, session in sessions.items():
            if name in SESSIONS and not isinstance(session, dict):
                problems.append(f"sessions.{name} must be an object {{\"affine\": ...}}")
            elif name in SESSIONS:
                problems += unknown_fields(session, ("affine",), f"sessions.{name}: ")
    if problems:
        raise Refused("\n".join(problems))
    return {"rtl": [str(Path(base) / f) for f in rtl], "clock_ns": clock, "util": util,
            "macro_cell": MACRO_CELL if instances else "", "macro_instances": instances}


def affine(sub, session):
    """The read-out constants of a session, {"x": [a, b], "y": [a, b]} with finite numbers."""
    value = sub.get("sessions", {}).get(session, {}) if isinstance(sub.get("sessions"), dict) else {}
    value = value.get("affine") if isinstance(value, dict) else None
    if value is None:
        raise Refused(f"no read-out constants sessions.{session}.affine")
    problems = unknown_fields(value, ("x", "y"), f"sessions.{session}.affine: ") if isinstance(value, dict) else []
    if not (isinstance(value, dict) and all(isinstance(value.get(k), list) and len(value[k]) == 2 and
                                            all(number(v) for v in value[k]) for k in "xy")):
        problems.append(f"sessions.{session}.affine must be {{\"x\": [a, b], \"y\": [a, b]}} with finite numbers")
    if problems:
        raise Refused("\n".join(problems))
    return value


def pipeline(sub):
    """The train and generate commands."""
    p = sub.get("pipeline")
    problems = unknown_fields(p, ("train", "generate"), "pipeline: ") if isinstance(p, dict) else []
    if not (isinstance(p, dict) and all(isinstance(p.get(k), str) and p[k].strip() for k in ("train", "generate"))):
        problems.append("pipeline.train and pipeline.generate must be commands (strings)")
    if problems:
        raise Refused("\n".join(problems))
    return p["train"], p["generate"]


def check_tree(base, sessions):
    """The layout of rtl/: problems as a list of messages."""
    base, problems = Path(base), []
    rtl = base / "rtl"
    if rtl.is_symlink() or not rtl.is_dir():
        return ["rtl/ is not a directory"]
    for root, dirs, files in os.walk(rtl):
        for name in dirs + files:
            path = Path(root, name)
            mode = os.lstat(path).st_mode
            if stat.S_ISLNK(mode):
                problems.append(f"{path.relative_to(base)}: a symbolic link (not allowed under rtl/)")
            elif not (stat.S_ISDIR(mode) or stat.S_ISREG(mode)):
                problems.append(f"{path.relative_to(base)}: not a regular file")
    gen = rtl / "gen"
    if gen.is_symlink() or not gen.is_dir():
        return problems + ["rtl/gen/ is missing (the files the pipeline generates)"]
    for name in sorted(os.listdir(gen)):
        if name not in SESSIONS or not stat.S_ISDIR(os.lstat(gen / name).st_mode):
            problems.append(f"rtl/gen/{name}: rtl/gen/ may hold only the session directories {', '.join(SESSIONS)}")
    for session in sessions:
        directory = gen / session
        if directory.is_symlink() or not directory.is_dir():
            problems.append(f"rtl/gen/{session}/ is missing")
            continue
        for name in sorted(os.listdir(directory)):
            path = directory / name
            if not stat.S_ISREG(os.lstat(path).st_mode):
                problems.append(f"rtl/gen/{session}/{name}: a session directory may hold regular files only")
            elif b"`include" in path.read_bytes():
                problems.append(f"rtl/gen/{session}/{name}: a generated file may not `include another file")
        if not os.path.isfile(directory / IMAGE):
            problems.append(f"rtl/gen/{session}/{IMAGE} is missing: the configuration image of the session, an empty "
                            "file for a design with nothing to configure")
    return problems


def code_view(text):
    """A Verilog text as the checks of rtl_problems() read it. Comments, strings and escaped identifiers are taken out
    in one pass from left to right, as both preprocessors read them, so a // inside a string or a " inside an escaped
    identifier cannot hide code: a line comment ends at the end of its line, a string at its closing quote or at a line
    end without a backslash, and an escaped identifier at ASCII white space; each string becomes "". Returns the two
    readings of the code, a block comment as nothing (Icarus deletes one inside a `define and joins the text around it)
    and as white space (elsewhere, and Yosys everywhere); the strings in order; whether the text has the macro
    operators; and whether an escaped identifier holds a backtick (Icarus expands macros inside escaped identifiers)."""
    parts, strings, operators, macro_in_escaped, position = [], [], False, False, 0
    for match in SOURCE.finditer(text):
        parts.append(text[position:match.start()])
        position = match.end()
        kind, token = match.lastgroup, match.group()
        if kind == "comment":
            parts.append(None if token.startswith("/*") else "")         # None: a block comment, read both ways
        elif kind == "operator":
            operators = True
            parts.append(" ")
        elif kind == "string":
            strings.append(token)
            parts.append('""')
        else:
            macro_in_escaped = macro_in_escaped or "`" in token
            parts.append(" _ ")
    parts.append(text[position:])
    views = tuple("".join(comment if part is None else part for part in parts) for comment in ("", " "))
    return views, strings, operators, macro_in_escaped


def rtl_problems(text):
    """What a Verilog file of a submission may not contain (RULES.md, section 6): the hardening reads it outside the
    sandbox, and no tool may read or write other files for it. System tasks and functions that read or write files or
    run commands (FILE_TASKS), an `include of anything but a plain string with the relative path of a Verilog file
    without '..', imports of C functions (DPI, which LibreLane's Yosys calls while it reads the design), and the macro
    constructs that could build these from pieces: token pasting and stringification, and a macro glued to the text
    around it, which both preprocessors join into one word, or inside an escaped identifier. Control characters other
    than tab and line ends are refused, since the preprocessors read them differently (Icarus ends a line comment at a
    carriage return, Yosys does not); a carriage return with a line feed is read as a line feed."""
    problems = []
    if CONTROL.search(text):
        problems.append("control characters other than tab and line ends (a carriage return without a line feed, a "
                        "form feed, ...): Icarus and Yosys read them differently")
    views, strings, operators, macro_in_escaped = code_view(text.replace("\r\n", "\n"))
    calls = sorted({m.group(1) for view in views for m in SYSTEM_NAME.finditer(view) if m.group(1) in FILE_TASKS})
    if calls:
        problems.append("system tasks that read or write files or run commands: " + ", ".join("$" + c for c in calls))
    includes = []
    for view in views:
        placeholders = {m.start(): i for i, m in enumerate(re.finditer('""', view))}
        for match in INCLUDE.finditer(view):
            literal = strings[placeholders[match.start(1)]] if match.group(1) else ""
            path = literal[1:-1]
            plain = re.fullmatch(r'"[^"\\\r\n]+"', literal) and not path.startswith("/") and ".." not in path
            if not (plain and path.endswith(VERILOG)) and literal not in includes:
                includes.append(literal)
    problems += ["an `include of anything but a plain string with the relative path of a .v, .sv, .vh or .svh file "
                 f"without '..': {literal or 'no string'}" for literal in includes]
    if any(s in ('"DPI-C"', '"DPI"') for s in strings):
        problems.append("an import or export of C functions (DPI)")
    if operators:
        problems.append("the macro operators `` `\" `\\`\" (token pasting and stringification)")
    if macro_in_escaped:
        problems.append("a backtick inside an escaped identifier: Icarus expands macros there")
    if any(glued(view) for view in views):
        problems.append("a macro glued to a word, a $ or another macro: the preprocessors join them into one word")
    return problems


def glued(view):
    """Whether a macro use is glued to the text before it, or the argument list of a macro call to the text after it."""
    if GLUED_BEFORE.search(view):
        return True
    for match in MACRO_CALL.finditer(view):
        depth, i = 0, match.end() - 1
        while i < len(view):
            depth += {"(": 1, ")": -1}.get(view[i], 0)
            i += 1
            if depth == 0:
                break
        if depth == 0 and GLUED_AFTER.match(view, i):
            return True
    return False


def rtl_files(base, sessions, architecture=True):
    """The files the tools may read as Verilog: with architecture, every file with a Verilog suffix under rtl/ outside
    rtl/gen/ (the rtl list and whatever it includes); every file of the session directories."""
    rtl, files = Path(base) / "rtl", []
    if architecture and rtl.is_dir():
        files += sorted(p for p in rtl.rglob("*") if p.suffix in VERILOG and p.is_file() and not p.is_symlink()
                        and p.relative_to(rtl).parts[0] != "gen")
    for session in sessions:
        directory = rtl / "gen" / session
        if directory.is_dir() and not directory.is_symlink():
            files += sorted(p for p in directory.iterdir() if p.is_file() and not p.is_symlink())
    return files


def check_rtl(base, sessions, architecture=True):
    """rtl_problems() of every file of rtl_files(), as messages."""
    return [f"{path.relative_to(base)}: {problem}" for path in rtl_files(base, sessions, architecture)
            for problem in rtl_problems(path.read_bytes().decode("latin-1"))]


def kept(base):
    """The top-level entries of a submission that the evaluation uses and keeps: KEPT_DIRS when they exist, the
    regular files of KEPT_FILES (the patterns as the shell expands them)."""
    names = [name for name in KEPT_DIRS if os.path.exists(os.path.join(base, name))]
    for pattern in KEPT_FILES:
        for path in sorted(glob.glob(os.path.join(glob.escape(str(base)), pattern))):
            if os.path.isfile(path) and os.path.basename(path) not in names:
                names.append(os.path.basename(path))
    return names


def picture_path(target):
    """The relative path of a picture that README.md shows (a link target), or None for anything else: an address, an
    absolute path, a path that leaves the folder or another suffix."""
    path = urllib.parse.unquote(target.split("#")[0].split("?")[0])
    if (not path or re.match(r"[A-Za-z][A-Za-z0-9+.-]*:", path) or path.startswith("/") or "\\" in path
            or "\0" in path or not path.lower().endswith(PICTURE_SUFFIXES)):
        return None
    path = posixpath.normpath(path)
    return None if path == ".." or path.startswith("../") else path


def pictures(base):
    """The pictures that the description README.md shows from the submission (RULES.md, section 6), as relative paths
    in the order of README.md, and the ones it shows but that are not kept, with the reason. A picture is the target
    of a Markdown image, an HTML img tag or a link definition: a relative path, without "..", to a regular file with a
    suffix of PICTURE_SUFFIXES, reached without a symbolic link. Pictures in KEPT_DIRS are kept with their folder;
    none is kept in STORED. They are kept up to MAX_PICTURES_MB MB in all, the first ones first."""
    if not plain_file(base, "README.md"):
        return [], []
    with open(os.path.join(base, "README.md"), encoding="utf-8", errors="replace") as f:
        text = f.read()
    keep, left_out, total = [], [], 0
    for match in PICTURE_LINK.finditer(text):
        path = picture_path(next(group for group in match.groups() if group))
        if path is None or path in keep or path in (p for p, _ in left_out) or path.split("/")[0] in KEPT_DIRS:
            continue
        if not plain_file(base, path):
            left_out.append((path, "not a regular file of the repository"))
        elif path.split("/")[0] in STORED:
            left_out.append((path, "the folder evaluation/ holds our report"))
        elif total + os.path.getsize(os.path.join(base, path)) > MAX_PICTURES_MB * 1e6:
            left_out.append((path, f"beyond {MAX_PICTURES_MB} MB of pictures in all"))
        else:
            keep.append(path)
            total += os.path.getsize(os.path.join(base, path))
    return keep, left_out


def copy(source, target, generated=True):
    """Copy what the evaluation uses and keeps of a submission (kept() and pictures()) to the new directory target, as
    cp -a does: symbolic links as links, modes and times kept; rtl/gen/ only when generated."""
    os.makedirs(target)
    for name in kept(source):
        src, dst = os.path.join(source, name), os.path.join(target, name)
        if os.path.islink(src):
            os.symlink(os.readlink(src), dst)
            shutil.copystat(src, dst, follow_symlinks=False)
        elif os.path.isdir(src):
            skip = (lambda d, names: ["gen"] if d == src else []) if name == "rtl" and not generated else None
            shutil.copytree(src, dst, symlinks=True, ignore=skip)
        else:
            shutil.copy2(src, dst)
    for path in pictures(source)[0]:
        os.makedirs(os.path.dirname(os.path.join(target, path)), exist_ok=True)
        shutil.copy2(os.path.join(source, path), os.path.join(target, path))


def missing(base):
    """What a submission lacks at its top level of NEEDED: a licence file and a description (RULES.md, section 6)."""
    names = kept(base)
    return [what for what, patterns in NEEDED.items()
            if not any(fnmatch.fnmatchcase(name, pattern) for name in names for pattern in patterns)]


def check(base, sessions, generated_only=False, submitted=False):
    """Validate a submission directory, or only what its pipeline generates; raises Refused with every problem, and
    returns the warnings: a licence file or a description missing at the top level, which refuses when submitted."""
    base = Path(os.path.abspath(base))
    sub = load(base / "submission.json")
    steps = [] if generated_only else [lambda: validate(sub, base), lambda: pipeline(sub)]
    problems = []
    for step in steps + [(lambda s=s: affine(sub, s)) for s in sessions]:
        try:
            step()
        except Refused as error:
            problems.append(str(error))
    problems += check_tree(base, sessions)
    problems += check_rtl(base, sessions, architecture=not generated_only)
    absent = [] if generated_only else [f"{what} is missing at the top level" for what in missing(base)]
    if submitted:
        problems += absent
    if problems:
        raise Refused("\n".join(problems))
    left_out = [] if generated_only else [f"README.md shows the picture {path}, which is not kept: {reason}"
                                          for path, reason in pictures(base)[1]]
    return left_out + ([] if submitted else
                       [f"{message}: needed before you submit (RULES.md, section 6)" for message in absent])


def arguments():
    ap = argparse.ArgumentParser(usage=USAGE, description=__doc__.split("\n\n")[0])
    ap.add_argument("submission", nargs="?", help="a submission.json: print its fields as shell assignments for eval")
    ap.add_argument("session", nargs="?", help="with a submission.json: the session whose include directory is printed")
    form = ap.add_mutually_exclusive_group()
    form.add_argument("--check", metavar="DIR", help="check a whole submission directory")
    form.add_argument("--check-generated", metavar="DIR",
                      help="check what a pipeline generated in a submission directory (evaluate/regenerate.sh)")
    form.add_argument("--pipeline", metavar="JSON", help="print TRAIN_CMD and GEN_CMD of a submission.json for eval")
    form.add_argument("--copy", nargs=2, metavar=("DIR", "NEW_DIR"),
                      help="copy what the evaluation uses and keeps of a submission to a new directory")
    ap.add_argument("--sessions", default=" ".join(SESSIONS), help="the sessions checked (default: all three)")
    ap.add_argument("--submitted", action="store_true",
                    help="with --check: a missing licence file or description refuses (evaluate/submit.sh)")
    ap.add_argument("--without-generated", action="store_true", help="with --copy: leave rtl/gen/ out")
    if len(sys.argv) == 1:
        ap.print_usage(sys.stderr)
        print(f"{ap.prog} --help explains the arguments", file=sys.stderr)
        sys.exit(2)
    a = ap.parse_args()
    form = a.check or a.check_generated or a.pipeline or a.copy
    if bool(form) == bool(a.submission) or (a.session and not a.submission):
        ap.error("give either a submission.json or one of --check, --check-generated, --pipeline and --copy")
    if any(s not in SESSIONS for s in a.sessions.split()):
        ap.error(f"--sessions: the sessions are {', '.join(SESSIONS)}")
    return a


def main():
    a = arguments()
    source = a.check or a.check_generated or a.pipeline or (a.copy and a.copy[0]) or a.submission
    if (a.check or a.check_generated or a.copy) and not os.path.isdir(source):
        print(f"subm.py: the folder {source} does not exist", file=sys.stderr)
        sys.exit(2)
    try:
        if a.check or a.check_generated:
            warnings = check(source, a.sessions.split(), generated_only=bool(a.check_generated),
                             submitted=a.submitted)
            print(f"{source}: valid", flush=True)
            for warning in warnings:
                print(f"subm.py: warning: {source}: {warning}", file=sys.stderr)
            return
        if a.pipeline:
            train, generate = pipeline(load(a.pipeline))
            print(f"TRAIN_CMD={shlex.quote(train)}; GEN_CMD={shlex.quote(generate)}")
            return
        if a.copy:
            try:
                copy(*a.copy, generated=not a.without_generated)
            except (OSError, shutil.Error) as error:
                sys.exit(f"subm.py: cannot copy {a.copy[0]} to {a.copy[1]}: {error}")
            return
        path = Path(os.path.abspath(a.submission))
        session = a.session or ""
        if session and session not in SESSIONS:
            raise Refused(f"unknown session {session}: the sessions are {', '.join(SESSIONS)}")
        fields = validate(load(path), path.parent)
        problems = check_rtl(path.parent, [session] if session else [])
        if problems:
            raise Refused("\n".join(problems))
    except Refused as error:
        print(f"subm.py: {source}: the submission is refused:", file=sys.stderr)
        print("\n".join("  " + line for line in str(error).splitlines()), file=sys.stderr)
        sys.exit(2)
    values = {
        "INCDIR": str(path.parent / INCLUDE_DIR.format(session=session)),
        "CLK_NS": f"{fields['clock_ns']:g}",
        "TOP": TOP,
        "UTIL": str(fields["util"]),
        "MACRO_CELL": fields["macro_cell"],
        "MACRO_INSTANCES": " ".join(fields["macro_instances"]),
    }
    print("RTL_FILES=(" + " ".join(shlex.quote(f) for f in fields["rtl"]) + "); "
          + "; ".join(f"{key}={shlex.quote(value)}" for key, value in values.items()))


if __name__ == "__main__":
    main()
