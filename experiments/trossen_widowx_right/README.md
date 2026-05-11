# Trossen WidowX (right arm only) — marker pick

Finetune GR00T-N1.7-3B on a Trossen single-arm dataset on a single 32 GB GPU.

## Prerequisites

- Local v3.0 LeRobot dataset at `/home/siddhant/trossen_datasets/local/marker_pick-right-only`
  (override with `DATASET_PARENT` / `REPO_ID` for `convert.sh`, `DATASET_PATH` elsewhere)
- `uv sync --all-extras` already run at the repo root

## Run

```bash
# 1. Convert v3.0 → v2.1 in place and drop modality.json into meta/.
#    Original is backed up to <name>_v3.0/.
bash experiments/trossen_widowx_right/convert.sh

# 2. Finetune. Per-device batch 1 + grad-accum 32 (effective batch 32),
#    bf16 on, LLM + vision encoder frozen.
bash experiments/trossen_widowx_right/train.sh

# 3. Open-loop eval (pred vs. ground-truth action plot) for one trajectory.
TRAJ_IDS="0 1 2" \
  bash experiments/trossen_widowx_right/eval.sh
```

Outputs land in `$HOME/gr00t_runs/widowx_right_marker_pick/` by default
(`OUTPUT_DIR` for the run dir, `MODEL_PATH` to point eval at a specific checkpoint).

## Common overrides

| Env var | Default | Used by |
|---|---|---|
| `DATASET_PATH` | `/home/siddhant/trossen_datasets/local/marker_pick-right-only` | train, eval |
| `OUTPUT_DIR` | `$HOME/gr00t_runs/widowx_right_marker_pick` | train |
| `BASE_MODEL_PATH` | `nvidia/GR00T-N1.7-3B` | train |
| `GLOBAL_BATCH_SIZE` | `1` (per-step, **not** effective) | train |
| `USE_WANDB` | `0` | train |
| `MODEL_PATH` | `<OUTPUT_DIR>/checkpoint-10000` | eval |
| `TRAJ_IDS` | `0` | eval |
| `ACTION_HORIZON` | `16` | eval |

Anything after the script name is passed through to the underlying entry point
(`examples/finetune.sh` for train, `gr00t/eval/open_loop_eval.py` for eval).

## If training OOMs

In order:
1. Drop `shard_size` (pass `-- --shard_size 256` to `train.sh`)
2. Enable gradient checkpointing — currently not exposed by `FinetuneConfig`;
   would need a one-line addition to `gr00t/configs/finetune_config.py` +
   `gr00t/experiment/launch_finetune.py`
