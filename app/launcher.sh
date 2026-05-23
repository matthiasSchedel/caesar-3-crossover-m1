#!/bin/zsh
set -euo pipefail
APPDIR="$(cd "$(dirname "$0")/.." && pwd)"
LOG="$HOME/Library/Logs/caesar-3-launcher.log"
exec >> "$LOG" 2>&1
echo "[$(date)] Launching Caesar III from $APPDIR"

CX=""
for candidate in "/tmp/starcraft-crossover-runtime/CrossOver.app" "/Applications/CrossOver.app"; do
  if [ -x "$candidate/Contents/SharedSupport/CrossOver/bin/wine" ]; then
    CX="$candidate/Contents/SharedSupport/CrossOver/bin"
    break
  fi
done
if [ -z "$CX" ]; then
  osascript -e 'display alert "CrossOver not found" message "Install CrossOver from https://www.codeweavers.com/crossover/"'
  exit 1
fi

BOTTLE="$HOME/Library/Application Support/CrossOver/Bottles/caesar3-cx"
if [ ! -d "$BOTTLE" ]; then
  osascript -e 'display alert "Caesar III bottle missing" message "Bottle caesar3-cx not found. See https://github.com/matthiasSchedel/caesar-3-crossover-m1 for setup."'
  exit 1
fi

EXE="$BOTTLE/drive_c/Games/Caesar3Demo/c3.exe"
if [ ! -f "$EXE" ]; then
  osascript -e "display alert \"Caesar III not installed\" message \"Game files missing at $EXE.\""
  exit 1
fi

cd "$(dirname "$EXE")"
if [ -n "ddraw=n,b" ]; then
  export WINEDLLOVERRIDES="ddraw=n,b"
fi
exec "$CX/wine" --bottle=caesar3-cx --workdir "C:\Games\Caesar3Demo" --cx-app="c3.exe"
