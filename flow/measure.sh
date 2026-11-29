#!/usr/bin/env bash
# The official power measurement of one session (RULES.md, section 2): the first 5000 test bins presented in real time
# to the hardened netlist with the session's configuration image, cell delays annotated (flow/gls.sh), and the per-pin
# OpenSTA power of that window (flow/power.sh).
#
# Usage: flow/measure.sh <submission dir> <session> <run dir> <out dir> [n_bins (default 5000)] [--start S]
# Output: <out dir>/measure.json; the simulation in <out dir>/gls, the power analysis in <out dir>/power. A finished
# measurement is reused when its inputs are unchanged (netlist, SDF, SPEF, stream and image; recorded in gls/stamp),
# so a hardening with a different netlist is always measured again.
# --start S measures another window of the test block, the bins S to S + n_bins - 1, presented from reset: the window
# the committee may choose (RULES.md, section 2). Its outputs compare with an RTL run of the same window's stream
# (data/make_stream.py --start S --n_bins n_bins), not with the lines of the whole block.
set -euo pipefail
usage() {          # <exit status>
  cat << 'EOF'
usage: flow/measure.sh <submission dir> <session> <run dir> <out dir> [n_bins] [--start S]
The official power measurement of one session on a hardened run (flow/gls.sh, then flow/power.sh); the result is
<out dir>/measure.json.
  n_bins     the bins of the window (default 5000)
  --start S  the window that starts at test bin S, presented from reset (default 0)
EOF
  exit "$1"
}
case "${1:-}" in -h|--help) usage 0 ;; esac
START=0
ARGS=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --start) START="$2"; shift 2 ;;
    *) ARGS+=("$1"); shift ;;
  esac
done
set -- "${ARGS[@]}"
[[ $# -ge 4 && "$START" =~ ^[0-9]+$ ]] || usage 2
F="$(cd "$(dirname "$0")" && pwd)"
source "$F/../env/env.sh" > /dev/null
neat_needs iverilog pdk librelane
SUB="$(cd "$1" && pwd)"
SESSION="$2"
RUN="$(cd "$3" && pwd -P)"
OUT="$4"
NB="${5:-5000}"
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
SUBM="$("$NEAT_PYTHON" "$F/../evaluate/subm.py" "$SUB/submission.json" "$SESSION")"
eval "$SUBM"                                                                 # INCDIR CLK_NS TOP MACRO_*
STREAM="$NEAT_ROOT/data/streams/$SESSION/test_w$NB.hex"
[[ "$START" -eq 0 ]] || STREAM="$NEAT_ROOT/data/streams/$SESSION/test_s${START}_w$NB.hex"
[[ -f "$STREAM" ]] || "$NEAT_PYTHON" "$NEAT_ROOT/data/make_stream.py" "$NEAT_ROOT/data/prepared/$SESSION.npz" \
  -o "$STREAM" --start "$START" --n_bins "$NB"
T0=$(date +%s)

# the inputs of the simulation; the date lines of the SDF and SPEF headers are left out, so that an identical netlist
# hardened again reuses its gate-level simulation
STAMP=$(cat "$RUN/final/nl/$TOP.nl.v" "$RUN"/final/sdf/nom_tt_025C_1v80/*.sdf "$RUN/final/spef/nom/$TOP.nom.spef" \
            "$STREAM" "${LOAD_HEX_OVERRIDE:-$INCDIR/neat_weights.hex}" 2> /dev/null |
        grep -av -E '^\*DATE |^[[:space:]]*\(DATE ' | sha256sum | cut -c1-16)
if [[ -s "$OUT/measure.json" && "$(cat "$OUT/gls/stamp" 2> /dev/null)" == "$STAMP" ]]; then
  echo "==> reusing the measurement in $OUT/measure.json (same netlist, SDF, SPEF, stream and image)"
  grep -E '"(p_total_uW|real_time_met|sdf_errors)"' "$OUT/measure.json"
  exit 0
fi
if [[ -s "$OUT/gls/rt.json" && -s "$OUT/gls/toggles.tsv" && "$(cat "$OUT/gls/stamp" 2> /dev/null)" == "$STAMP" ]]; then
  echo "==> reusing the gate-level simulation in $OUT/gls"
else
  rm -rf "$OUT/gls"
  "$F/gls.sh" "$RUN" "$SUB" "$SESSION" "$STREAM" "$OUT/gls" "$NB" || true      # an overrun is recorded, not fatal
  grep -q '"clk_cycles_in_window": [0-9]' "$OUT/gls/rt.json" 2> /dev/null ||        # the testbench's summary line
    { echo "the gate-level simulation did not finish (see $OUT/gls/sim.log)"; exit 1; }
  echo "$STAMP" > "$OUT/gls/stamp"
fi
TOP="$TOP" MACRO_CELL="$MACRO_CELL" MACRO_INSTANCES="$MACRO_INSTANCES" \
  "$F/power.sh" "$RUN" "$OUT/gls" "$CLK_NS" "$OUT/power"

MINUTES=$(( ($(date +%s) - T0) / 60 ))
"$NEAT_PYTHON" - "$OUT/gls/rt.json" "$OUT/power/power.json" "$OUT/measure.json" "$SESSION" "$CLK_NS" "$MINUTES" \
    "$START" \
    "$(iverilog -V 2>&1 | head -n 1)" \
    "$(git -C "$LIBRELANE_ROOT" describe --tags --always 2> /dev/null || echo unknown)" \
    "$(head -n 1 "$PDK_ROOT/$PDK/SOURCES" 2> /dev/null || echo unknown)" <<'PY'
import json, sys
rt, power = json.load(open(sys.argv[1])), json.load(open(sys.argv[2]))
out, session, clk, minutes, start = sys.argv[3], sys.argv[4], float(sys.argv[5]), int(sys.argv[6]), int(sys.argv[7])
measure = {"session": session, "clock_period_ns": clk, "activity": "SDF-annotated gate level, typical corner",
           "first_bin": start, "runtime_min": minutes, "simulator": sys.argv[8], "librelane": sys.argv[9],
           "pdk": sys.argv[10]}
measure.update({k: rt[k] for k in ("bins", "events", "overruns", "clk_cycles_in_window", "latency_ns_mean",
                                   "latency_ns_max", "active_ns_mean", "active_ns_max", "sdf_errors") if k in rt})
measure["cycles_per_bin"] = rt["clk_cycles_in_window"] / rt["bins"]
measure.update(power)
measure["real_time_met"] = rt["overruns"] == 0 and rt["pass"]
json.dump(measure, open(out, "w"), indent=1)
print(json.dumps(measure, indent=1))
PY
