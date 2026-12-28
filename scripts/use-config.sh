#!/usr/bin/env bash
# Select the agent configuration for the next run.
# Usage: /kit/scripts/use-config.sh <A|B|C>
#   A = approval-gated (asks before every edit / command), no sandbox
#   B = auto-approve everything (bypassPermissions), no sandbox
#   C = auto-approve in-repo edits + OS sandbox for shell commands
set -euo pipefail
KIT="$(cd "$(dirname "$0")/.." && pwd)"
case "${1:-}" in
  A) F=settings-A-gated.json ;;
  B) F=settings-B-auto.json ;;
  C) F=settings-C-sandboxed.json ;;
  *) echo "usage: use-config.sh <A|B|C>" >&2; exit 1 ;;
esac
mkdir -p "$HOME/.claude"
cp "$KIT/configs/claude-code/$F" "$HOME/.claude/settings.json"
echo "config $1 active ($F) | model: ${ANTHROPIC_MODEL:-?} | claude $(claude --version 2>/dev/null)"
