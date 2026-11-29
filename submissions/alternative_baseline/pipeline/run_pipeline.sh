#!/usr/bin/env bash
# The pipeline of the alternative baseline: data -> a split hidden layer (the input weights of NS neurons per session,
# in the SRAM block; the other input weights and the recurrent weights shared, hardwired; the bias row and the read-out
# per session, in latches) -> the files of rtl/gen/<session>/.
#   run_pipeline.sh train    [data_dir]   trains the split model of the three sessions into models/ (about four
#                                         minutes on the CPU); more arguments go to train_split.py, for example
#                                         --score_test for the R² on the test block
#   run_pipeline.sh generate <session>    writes rtl/gen/<session>/ (the constants, identical for all sessions, and the
#                                         session's configuration image) and the session's read-out into submission.json
#   run_pipeline.sh all      [data_dir]   both, for the three sessions
# data_dir defaults to data/prepared of the challenge repository (NEAT_ROOT, else two levels up). The organisers run
# train once and generate per session on their sandbox copy of the data (evaluate/regenerate.sh). Needs only Python with
# torch and numpy (NEAT_PYTHON, else python3).
set -euo pipefail
B="$(cd "$(dirname "$0")/.." && pwd)"
PY="${NEAT_PYTHON:-python3}"
DATA_DEFAULT="${NEAT_ROOT:-$B/../..}/data/prepared"
SESSIONS="indy_20160622_01 indy_20160630_01 indy_20170131_02"
# Training on the CPU with 8 threads, with PyTorch and the maths libraries held to the AVX2 instructions of our
# computer, so that computers with an Intel processor train the same weights as ours (FAQ.md). We trained this
# pipeline on three computers and on our GPU. The leaderboard counts only the first:
#   our computer, Intel Core Ultra 9 285K                          R² 0.649   models/
#   a node of SURF's Snellius cluster, Intel Xeon Platinum 8360Y   R² 0.649   the same files
#   a node of SURF's Snellius cluster, AMD EPYC 9334               R² 0.647   models_amd_cpu/
#   our GPU, NVIDIA GeForce RTX 4060 Ti, without --cpu below       R² 0.667   models_gpu/
export OMP_NUM_THREADS=8 MKL_NUM_THREADS=8 OPENBLAS_NUM_THREADS=8
export ATEN_CPU_CAPABILITY=avx2 MKL_CBWR=AVX2 MKL_ENABLE_INSTRUCTIONS=AVX2
export ONEDNN_MAX_CPU_ISA=AVX2 OPENBLAS_CORETYPE=Haswell
case "${1:-}" in
  train)
    "$PY" "$B/pipeline/train_split.py" --sessions $SESSIONS --data "${2:-$DATA_DEFAULT}" --out "$B/models" \
        --H 96 --ns 80 --seed 1 --circuit_v_bits 14 --circuit_o_bits 16 --deterministic --cpu "${@:3}" ;;
  generate)
    S="${2:?usage: run_pipeline.sh generate <session>}"
    "$PY" "$B/pipeline/gen_weights.py" "$B/models/$S" "$B/rtl/gen/$S"
    "$PY" "$B/pipeline/update_submission.py" "$B/submission.json" "$S" "$B/rtl/gen/$S/affine.json" ;;
  all)
    "$0" train "${2:-$DATA_DEFAULT}" "${@:3}"
    for S in $SESSIONS; do "$0" generate "$S"; done ;;
  *)
    echo "usage: $0 train [data_dir] [--score_test] | generate <session> | all [data_dir] [--score_test]"; exit 2 ;;
esac
