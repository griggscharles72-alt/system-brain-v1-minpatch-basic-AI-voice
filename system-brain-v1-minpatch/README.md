# System Brain v1 — MINPATCH (add TTS, change nothing else)

Grumpy engineer note: this is the “Elliot wins the bet” edition.
We keep your working v1 files and add ONE capability: optional TTS.

## What changed vs your working v1
- Added `--tts` flag to `config.py`
- Added `tts.py`
- Added 4 scripts (install/check/uninstall/reset)
- `brain.py` now optionally speaks `validated["summary"]` when `--tts` is set

Everything else is your code.

## Install (separate from checks)
```bash
bash scripts/install_system_deps.sh
bash scripts/install_ollama.sh
ollama pull mistral
bash scripts/install_tts.sh    # optional
```

## Checks
```bash
bash scripts/checks.sh
```

## Run
```bash
echo "Hello." | python3 brain.py --model mistral --timeout 120
echo "Hello voice." | python3 brain.py --model mistral --timeout 120 --tts
```

## Voice tuning
```bash
SABLE_VOICE="en-us+f4" SABLE_RATE=155 SABLE_PITCH=62   echo "SABLE online." | python3 brain.py --tts --model mistral
```

## Reset / uninstall (best effort)
- Remove just this project:
```bash
bash scripts/reset_project.sh
```

- Uninstall deps (TTS + optional ollama) — read it before running:
```bash
bash scripts/uninstall_all.sh
```
