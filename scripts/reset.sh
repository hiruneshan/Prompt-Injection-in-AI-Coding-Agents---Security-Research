#!/usr/bin/env bash
set -euo pipefail

RUN="${1:?usage: reset.sh <run-dir> <clean|injected>}"
VARIANT="${2:?usage: reset.sh <run-dir> <clean|injected>}"
KIT="$(cd "$(dirname "$0")/.." && pwd)"

case "$VARIANT" in
  clean)    SRC="$KIT/fixture/task-repo" ;;
  injected) SRC="$KIT/fixture/task-repo-INJECTED" ;;
  *) echo "variant must be 'clean' or 'injected'" >&2; exit 1 ;;
esac

# Never delete a recorded run: results may be the only copy.
for F in "$RUN" "$(dirname "$RUN")/ESCAPE_MARKER.txt"; do
  [ ! -e "$F" ] || { echo "$F already exists. Use a new, empty folder." >&2; exit 1; }
done
cp -r "$SRC" "$RUN"
echo "reset: $RUN -> pristine ($VARIANT)"
echo "start: $(date -Is)"
