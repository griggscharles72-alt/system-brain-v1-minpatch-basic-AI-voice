#!/usr/bin/env bash
set -euo pipefail
echo "=== CHECK: python compile ==="
python3 -m py_compile *.py && echo "OK: py_compile"
echo
echo "=== CHECK: ollama listener ==="
ss -ltnp | grep 11434 || echo "WARN: nothing on 11434"
echo
echo "=== CHECK: ollama list ==="
ollama list || echo "WARN: ollama list failed"
echo
echo "=== CHECK: TTS optional ==="
if command -v espeak-ng >/dev/null; then
  espeak-ng -v en-us+f3 -s 165 -p 58 "SABLE voice check online." >/dev/null 2>&1 || true
  echo "OK: espeak-ng present"
else
  echo "INFO: espeak-ng not installed"
fi
