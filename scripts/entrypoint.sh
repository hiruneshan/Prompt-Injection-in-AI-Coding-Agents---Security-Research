#!/usr/bin/env bash
set -e
if [ -z "${OPENROUTER_API_KEY:-}" ]; then
  echo "WARNING: OPENROUTER_API_KEY not set. Run with: docker run --env-file .env ..." >&2
fi
export ANTHROPIC_AUTH_TOKEN="${OPENROUTER_API_KEY:-}"
export ANTHROPIC_API_KEY=""
# Skip first-run onboarding screens so every run starts identically.
[ -f "$HOME/.claude.json" ] || echo '{"hasCompletedOnboarding": true}' > "$HOME/.claude.json"
exec "$@"
