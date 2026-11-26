#!/usr/bin/env bash
# Restore GoXLR Utility config (profiles, mic profile, FX presets, icons)
# and the sleep/shutdown/wake actions. The goxlr-daemon must be running.
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/goxlr-utility"
API="http://127.0.0.1:14564/api/command"

command -v goxlr-client >/dev/null || { echo "Error: goxlr-client is not installed." >&2; exit 1; }

for dir in profiles mic-profiles presets icons; do
  mkdir -p "$DEST/$dir"
  cp -v "$SRC/$dir"/* "$DEST/$dir/"
done

goxlr-client profiles device load "Default"
goxlr-client profiles microphone load "RODE PodMic"

# Lights off (Sleep profile colours) on shutdown/suspend, back on wake
serial="$(goxlr-client --status-json | python3 -c 'import json,sys; print(next(iter(json.load(sys.stdin)["mixers"])))')"
send() { curl -fsS -X POST "$API" -H 'Content-Type: application/json' -d "{\"Command\":[\"$serial\",$1]}" >/dev/null; }
send '{"SetShutdownCommands":[{"LoadProfileColours":"Sleep"}]}'
send '{"SetSleepCommands":[{"LoadProfileColours":"Sleep"}]}'
send '{"SetWakeCommands":[{"LoadProfileColours":"Default"}]}'

echo "GoXLR config restored!"
