#!/usr/bin/env bash
set -euo pipefail
sudo apt-get update
sudo apt-get install -y espeak-ng alsa-utils
echo "OK: TTS installed"
