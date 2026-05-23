#!/usr/bin/env bash
set -euo pipefail

BOTTLE="${BOTTLE:-caesar3-cx}"
CX_APP="${CX_APP:-}"
if [[ -z "$CX_APP" ]]; then
  if [[ -x /tmp/starcraft-crossover-runtime/CrossOver.app/Contents/SharedSupport/CrossOver/bin/wine ]]; then
    CX_APP=/tmp/starcraft-crossover-runtime/CrossOver.app
  else
    CX_APP=/Applications/CrossOver.app
  fi
fi

CX_BIN="$CX_APP/Contents/SharedSupport/CrossOver/bin"
BOTTLE_DIR="$HOME/Library/Application Support/CrossOver/Bottles/$BOTTLE"
GAME_DIR="${GAME_DIR:-$BOTTLE_DIR/drive_c/Games/Caesar3Demo}"
EXE="${EXE:-c3.exe}"

if [[ ! -x "$CX_BIN/wine" ]]; then
  printf 'CrossOver wine not found at: %s\n' "$CX_BIN/wine" >&2
  exit 1
fi

if [[ ! -d "$BOTTLE_DIR" ]]; then
  printf 'Missing CrossOver bottle: %s\n' "$BOTTLE_DIR" >&2
  exit 1
fi

if [[ ! -f "$GAME_DIR/$EXE" ]]; then
  printf 'Missing game executable: %s\n' "$GAME_DIR/$EXE" >&2
  exit 1
fi

cd "$GAME_DIR"
export WINEDLLOVERRIDES="${WINEDLLOVERRIDES:-ddraw=n,b}"
exec "$CX_BIN/wine" --bottle="$BOTTLE" --workdir 'C:\Games\Caesar3Demo' --cx-app="$EXE"
