#!/usr/bin/env bash
# Regenerate stable and Nightly icons from their SVG masters in assets/app-icon.
#
# Needs: resvg (cargo install resvg / brew install resvg) and cargo (for `cargo xtask ico|icns`).
# The outputs are committed, so packaging never needs these tools.
#
#   packaging/icons.sh
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIR="$ROOT/assets/app-icon"
SVG="$DIR/materialcraft.svg"
ID=org.openw4.aematerial
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

command -v resvg >/dev/null || { echo "error: resvg not found (cargo install resvg)" >&2; exit 1; }

render() { resvg -w "$2" -h "$2" "$1" "$3" </dev/null; }

# Linux hicolor theme (the 256 one is also the runtime window icon and the README icon).
for s in 16 24 32 48 64 128 256 512; do
  mkdir -p "$DIR/hicolor/${s}x${s}/apps"
  render "$SVG" "$s" "$DIR/hicolor/${s}x${s}/apps/$ID.png"
done
mkdir -p "$DIR/hicolor/scalable/apps"
cp "$DIR/materialcraft-small.svg" "$DIR/hicolor/scalable/apps/$ID.svg"

xtask() { (cd "$ROOT" && cargo run -q -p xtask -- "$@"); }

render_bundle() {
  local stem="$1" source="$DIR/$1.svg" mac="$TMP/mac.svg" size
  local -a ico=() icns=()

  # The macOS tile occupies 824/1024 of the canvas.
  sed 's/viewBox="0 0 512 512"/viewBox="-62.136 -62.136 636.272 636.272"/' "$source" >"$mac"
  grep -q 'viewBox="-62.136' "$mac" || { echo "error: $source has no 512 viewBox" >&2; return 1; }
  render "$source" 1024 "$DIR/$stem-1024.png"

  for size in 16 20 24 32 40 48 64 128 256; do
    render "$source" "$size" "$TMP/ico-$size.png"
    ico+=("$TMP/ico-$size.png")
  done
  xtask ico "$DIR/$stem.ico" "${ico[@]}"

  for size in 16 32 64 128 256 512 1024; do
    render "$mac" "$size" "$TMP/icns-$size.png"
    icns+=("$TMP/icns-$size.png")
  done
  xtask icns "$DIR/$stem.icns" "${icns[@]}"
}

render_bundle materialcraft
render_bundle materialcraft-nightly
render "$DIR/materialcraft-nightly.svg" 256 "$DIR/materialcraft-nightly.png"
echo "icons written to $DIR"
