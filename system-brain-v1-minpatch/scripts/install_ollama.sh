#!/usr/bin/env bash
set -euo pipefail
curl -fsSL https://ollama.com/install.sh | sh
echo "OK: ollama installed"
echo "Next: ollama pull mistral"
