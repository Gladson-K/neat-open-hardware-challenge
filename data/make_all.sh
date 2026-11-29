#!/usr/bin/env bash
# Prepare everything the testbench and the evaluation need from the downloaded recordings (data/download.sh): the
# prepared sessions, the sandbox copies, and the standard token streams test_full.hex, test_w5000.hex and
# test_empty_w5000.hex.
# Usage: data/make_all.sh [directory of the raw .mat files, default data/raw]
set -euo pipefail
usage() {          # <exit status>
  cat << 'EOF'
usage: data/make_all.sh [raw dir]
Prepares the sessions, their sandbox copies and the token streams from the recordings in <raw dir> (default:
data/raw, filled by data/download.sh).
EOF
  exit "$1"
}
case "${1:-}" in -h|--help) usage 0 ;; esac
[[ $# -le 1 ]] || usage 2
D="$(cd "$(dirname "$0")" && pwd)"
source "$D/../env/env.sh" > /dev/null
RAW="${1:-$D/raw}"
RUN=("${NEAT_LOWPRI[@]}" "$NEAT_PYTHON")
for s in indy_20160622_01 indy_20160630_01 indy_20170131_02; do
  [[ -f "$D/prepared/$s.npz" ]] || "${RUN[@]}" "$D/prepare_data.py" "$RAW/$s.mat" --out "$D/prepared"
  "${RUN[@]}" "$D/make_sandbox.py" "$D/prepared/$s.npz" -o "$D/sandbox/$s.npz"
  "${RUN[@]}" "$D/make_stream.py" "$D/prepared/$s.npz" -o "$D/streams/$s/test_full.hex"
  "${RUN[@]}" "$D/make_stream.py" "$D/prepared/$s.npz" -o "$D/streams/$s/test_w5000.hex" --n_bins 5000
  "${RUN[@]}" "$D/make_stream.py" "$D/prepared/$s.npz" -o "$D/streams/$s/test_empty_w5000.hex" --n_bins 5000 --empty
done
echo "data ready: $D/prepared $D/sandbox $D/streams"
