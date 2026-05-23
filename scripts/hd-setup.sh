#!/usr/bin/env bash
set -euo pipefail

TMPDIR="${TMPDIR:-/tmp}/caesar3-hd-setup"
APPDIR="${APPDIR:-$HOME/Applications}"
mkdir -p "$TMPDIR" "$APPDIR"

download() {
  local url="$1"
  local out="$2"
  curl -L --fail --output "$out" "$url"
}

install_dmg_app() {
  local dmg="$1"
  local app_name="$2"
  local mount
  mount="$(hdiutil attach -nobrowse -readonly "$dmg" | awk '/\/Volumes\//{print substr($0,index($0,"/Volumes/")); exit}')"
  trap 'hdiutil detach "$mount" >/dev/null 2>&1 || true' RETURN
  local bin="$mount/$app_name.app/Contents/MacOS/$app_name"
  file "$bin" | grep -q 'arm64'
  ditto "$mount/$app_name.app" "$APPDIR/$app_name.app"
  hdiutil detach "$mount" >/dev/null
  trap - RETURN
}

download \
  "https://github.com/bvschaik/julius/releases/download/v1.8.0/julius-1.8.0-mac.dmg" \
  "$TMPDIR/julius-1.8.0-mac.dmg"
download \
  "https://github.com/Keriew/augustus/releases/download/v4.0.0/augustus-4.0.0-mac.dmg" \
  "$TMPDIR/augustus-4.0.0-mac.dmg"

install_dmg_app "$TMPDIR/julius-1.8.0-mac.dmg" "julius"
install_dmg_app "$TMPDIR/augustus-4.0.0-mac.dmg" "augustus"

echo "Installed Julius and Augustus to $APPDIR"
