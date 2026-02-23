#!/usr/bin/env bash
set -euo pipefail
sudo apt-get update
sudo apt-get install -y python3 sqlite3 curl ca-certificates
echo "OK: system deps installed"
