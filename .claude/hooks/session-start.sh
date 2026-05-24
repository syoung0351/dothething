#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

BASE="/tmp/dothething"
VENV="$BASE/venv"

mkdir -p "$BASE"

# Create Python venv if needed
if [ -d "$VENV" ] && [ ! -f "$VENV/bin/activate" ]; then rm -rf "$VENV"; fi
if [ ! -d "$VENV" ]; then
    echo "▸ Creating Python environment..."
    python3 -m venv "$VENV"
fi

source "$VENV/bin/activate"

# Install Python dependencies (matches dtt.sh .deps_v7 marker)
if [ ! -f "$BASE/.deps_v7" ]; then
    echo "▸ Installing Python dependencies..."
    pip install -q -U pip setuptools wheel 2>/dev/null
    pip install -q requests httpx "prompt_toolkit>=3" \
        lxml beautifulsoup4 pyyaml Pillow tiktoken \
        markitdown pypdf python-docx openpyxl tabulate mcp \
        rich textual agentmail 2>/dev/null
    touch "$BASE/.deps_v7"
fi

echo "▸ Python environment ready"
