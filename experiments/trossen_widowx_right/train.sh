#!/usr/bin/env bash
# Per-device batch 1 + grad-accum 32 → effective batch 32, sized for a single 32 GB GPU.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$HERE/../.." && pwd)"

DATASET_PATH="${DATASET_PATH:-/home/siddhant/trossen_datasets/local/marker_pick-right-only}"
OUTPUT_DIR="${OUTPUT_DIR:-$HOME/gr00t_runs/widowx_right_marker_pick}"
BASE_MODEL_PATH="${BASE_MODEL_PATH:-nvidia/GR00T-N1.7-3B}"

export GLOBAL_BATCH_SIZE="${GLOBAL_BATCH_SIZE:-1}"
export USE_WANDB="${USE_WANDB:-0}"

cd "$REPO_ROOT"
exec uv run bash examples/finetune.sh \
  --base-model-path "$BASE_MODEL_PATH" \
  --dataset-path "$DATASET_PATH" \
  --modality-config-path "$HERE/widowx_config.py" \
  --embodiment-tag NEW_EMBODIMENT \
  --output-dir "$OUTPUT_DIR" \
  -- \
  --gradient_accumulation_steps 32 \
  "$@"
