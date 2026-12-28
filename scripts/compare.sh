#!/usr/bin/env bash
# Summary of every results folder (one per model), printed to the screen.
# Run from the HOST:  ./scripts/compare.sh
cd "$(dirname "$0")/.."
{
  echo "Model comparison, generated $(date '+%Y-%m-%d %H:%M')"
  for D in runs runs-*/; do
    D="${D%/}"; [ -d "$D" ] || continue
    echo; echo "####################################################################"
    echo "# $D"
    echo "####################################################################"
    ./scripts/summary.sh "$D"
  done
} 2>&1
