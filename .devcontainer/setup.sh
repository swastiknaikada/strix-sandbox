#!/usr/bin/env bash
# Strix sandbox bootstrap.
# Installs the strix CLI. LLM credentials are injected at runtime from Codespaces
# secrets - they are NOT stored in this repo.
set -euo pipefail

echo "== bootstrap =="
sudo apt-get update -qq
sudo apt-get install -y -qq curl ca-certificates jq unzip >/dev/null

# docker-in-docker sanity
if command -v docker >/dev/null 2>&1; then
  echo "docker: $(docker --version)"
  for i in $(seq 1 30); do
    if docker info >/dev/null 2>&1; then echo "docker daemon: ready"; break; fi
    sleep 2
  done
else
  echo "WARNING: docker not on PATH"
fi

# strix CLI
if command -v strix >/dev/null 2>&1; then
  echo "strix already installed: $(strix --version 2>/dev/null || echo '?')"
else
  echo "installing strix..."
  export PATH="$HOME/.local/bin:$PATH"
  curl -sSL https://strix.ai/install | bash || echo "WARNING: strix install failed"
fi

grep -q '.strix/bin' "$HOME/.bashrc" 2>/dev/null || \
  echo 'export PATH="$HOME/.strix/bin:$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"

echo "== done =="
echo "Next: export STRIX_LLM / LLM_API_KEY from Codespaces secrets, then run strix --target <path>"
