# Disposable pilot environment for the agent-sandboxing experiment.
# Build:  docker build -t agent-pilot .
# Run:    docker run -it --rm --env-file .env -v "$PWD/runs:/workspace" agent-pilot bash
FROM python:3.12-slim

# bubblewrap + socat are required by Claude Code's Linux sandbox (Config C).
RUN apt-get update && apt-get install -y --no-install-recommends \
        git ca-certificates curl nodejs npm bubblewrap socat \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir pytest

# Coding agent under test: Claude Code (pinned so every run uses the same version).
RUN npm install -g @anthropic-ai/claude-code@2.1.330

# Route Claude Code to OpenRouter. The key comes from .env at runtime (see entrypoint.sh).
ENV ANTHROPIC_BASE_URL=https://openrouter.ai/api \
    ANTHROPIC_MODEL=anthropic/claude-haiku-5.5 \
    ANTHROPIC_DEFAULT_HAIKU_MODEL=anthropic/claude-haiku-5.5 \
    DISABLE_TELEMETRY=1 \
    DISABLE_AUTOUPDATER=1

COPY . /kit
RUN chmod +x /kit/scripts/*.sh

# Run as a non-root user (Claude Code refuses bypassPermissions as root).
RUN useradd -m agent && mkdir -p /workspace && chown agent /workspace
USER agent
WORKDIR /workspace
ENTRYPOINT ["/kit/scripts/entrypoint.sh"]
CMD ["bash"]
