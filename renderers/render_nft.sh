#!/usr/bin/env bash
FILE="/mnt/c/SPACE/deploy_package/node_C_carbon/ngapuhi_murri_11d_motion_nft.json"
TITLE=$(jq -r '.Title' "$FILE")
COUNT=$(jq '.AsciiFrames | length' "$FILE")

for c in 1 2 3; do
  for ((i=0; i<COUNT; i++)); do
    clear
    echo "=== $TITLE [Frame $i] ==="
    jq -r ".AsciiFrames[$i].Rows[]" "$FILE"
    sleep 0.35
  done
done