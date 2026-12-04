#!/usr/bin/env bash
# Deterministic offline CPU pipeline for Multiplier-Free PoT3 Hybrid GamAM-MLP.
#   pipeline/run_pipeline.sh train    <data_dir>   trains shared PoT3 trunk + per-session projections/readouts
#   pipeline/run_pipeline.sh generate <session>    writes rtl/gen/<session>/ and updates submission.json
#   pipeline/run_pipeline.sh all      <data_dir>   both, for all three sessions
set -euo pipefail
B="$(cd "$(dirname "$0")/.." && pwd)"
PY="${NEAT_PYTHON:-python3}"

# Single-thread deterministic linear algebra + AVX2 ISA pinning for exact cross-CPU reproducibility
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
export ATEN_CPU_CAPABILITY=avx2 MKL_CBWR=AVX2 MKL_ENABLE_INSTRUCTIONS=AVX2
export ONEDNN_MAX_CPU_ISA=AVX2 OPENBLAS_CORETYPE=Haswell

SESSIONS="indy_20160622_01 indy_20160630_01 indy_20170131_02"
case "${1:-}" in
  train)
    "$PY" "$B/pipeline/train.py" "${2:?usage: run_pipeline.sh train <data_dir>}" $SESSIONS ;;
  generate)
    "$PY" "$B/pipeline/generate.py" "${2:?usage: run_pipeline.sh generate <session>}" ;;
  all)
    "$0" train "${2:?usage: run_pipeline.sh all <data_dir>}"
    for S in $SESSIONS; do "$0" generate "$S"; done ;;
  *)
    echo "usage: $0 train <data_dir> | generate <session> | all <data_dir>"; exit 2 ;;
esac
