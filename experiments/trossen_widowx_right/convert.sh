#!/usr/bin/env bash
# The converter renames the original v3.0 dir to <name>_v3.0 as a backup.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$HERE/../.." && pwd)"

DATASET_PARENT="${DATASET_PARENT:-/home/siddhant/trossen_datasets/local}"
REPO_ID="${REPO_ID:-marker_pick-right-only}"
DATASET_ROOT="$DATASET_PARENT/$REPO_ID"

cd "$REPO_ROOT"
uv run --project scripts/lerobot_conversion \
  python scripts/lerobot_conversion/convert_v3_to_v2.py \
  --repo-id "$REPO_ID" \
  --root "$DATASET_PARENT"

cp "$HERE/modality.json" "$DATASET_ROOT/meta/modality.json"
echo "Wrote $DATASET_ROOT/meta/modality.json"
