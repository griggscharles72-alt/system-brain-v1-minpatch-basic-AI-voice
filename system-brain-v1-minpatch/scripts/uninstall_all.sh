#!/usr/bin/env bash
set -euo pipefail

echo "This is BEST-EFFORT and may remove packages/services."
echo "Read this file before running on a production box."
echo

read -r -p "Type YES to continue: " ans
if [ "$ans" != "YES" ]; then
  echo "Abort."
  exit 1
fi

echo "Stopping ollama service (if present)..."
sudo systemctl stop ollama 2>/dev/null || true
sudo systemctl disable ollama 2>/dev/null || true

echo "Removing TTS packages..."
sudo apt-get remove -y espeak-ng alsa-utils || true
sudo apt-get autoremove -y || true

echo "Attempting to remove ollama binary/service files (may vary by installer)..."
sudo rm -f /usr/local/bin/ollama || true
sudo rm -f /etc/systemd/system/ollama.service || true
sudo systemctl daemon-reload || true

echo "NOTE: The installer may have created a user 'ollama' and directories under /var/lib/ollama."
echo "If you want those removed too (destructive), do it manually after inspection:"
echo "  sudo rm -rf /var/lib/ollama /usr/share/ollama  (ONLY if you are sure)"
echo
echo "OK: uninstall script finished (best-effort)."
