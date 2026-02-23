#!/usr/bin/env bash
set -euo pipefail
echo "Resetting project artifacts (data/ only)..."
rm -f data/memory.sqlite || true
echo "OK: project reset"
