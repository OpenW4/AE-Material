#!/usr/bin/env bash
# Stage the AE-Material Nightly-only handoff for the Arch packager.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
source_tree="$1"
work="$2"
destination="$3"
basename="$4"
stage="$work/$basename"

mkdir -p "$work"
cp -R "$source_tree" "$stage"
mkdir "$stage/bin/.materialcraft-nightly"
mv "$stage/bin/ae-material" "$stage/bin/.materialcraft-nightly/ae-material"
cp "$here/nightly-arch-launch.sh" "$stage/bin/ae-material"
chmod 755 "$stage/bin/ae-material"
tar -C "$work" -czf "$destination/$basename.tar.gz" "$basename"
echo "wrote $destination/$basename.tar.gz"
