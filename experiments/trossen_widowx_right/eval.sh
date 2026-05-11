#!/usr/bin/env bash
# Pass trajectory indices via TRAJ_IDS (space-separated).
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$HERE/../.." && pwd)"

DATASET_PATH="${DATASET_PATH:-/home/siddhant/trossen_datasets/local/marker_pick-right-only}"
MODEL_PATH="${MODEL_PATH:-$HOME/gr00t_runs/widowx_right_marker_pick/checkpoint-10000}"
TRAJ_IDS="${TRAJ_IDS:-0}"
STEPS="${STEPS:-400}"
ACTION_HORIZON="${ACTION_HORIZON:-16}"
SAVE_PLOT_PATH="${SAVE_PLOT_PATH:-$HOME/gr00t_runs/widowx_right_marker_pick/eval}"

cd "$REPO_ROOT"
exec uv run python gr00t/eval/open_loop_eval.py \
  --dataset-path "$DATASET_PATH" \
  --model-path "$MODEL_PATH" \
  --embodiment-tag NEW_EMBODIMENT \
  --traj-ids $TRAJ_IDS \
  --action-horizon "$ACTION_HORIZON" \
  --steps "$STEPS" \
  --save-plot-path "$SAVE_PLOT_PATH" \
  "$@"
