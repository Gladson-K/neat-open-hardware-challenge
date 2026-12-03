#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
PY="${NEAT_PYTHON:-python3}"
"$PY" -m unittest discover -s tests -p 'test_*.py' -v
for dir in designs/*/tests; do
  [ -d "$dir" ] || continue
  "$PY" -m unittest discover -s "$dir" -p 'test_*.py' -v
done
