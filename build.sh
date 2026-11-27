#!/usr/bin/env bash
# Stop the node, tar the data dir, hash it, restart. Ugly but reliable.
set -euo pipefail

data="${1:?usage: build.sh <data-dir> <name>}"
name="${2:?usage: build.sh <data-dir> <name>}"
out="${OUT:-/srv/snapshots}"
unit="${UNIT:-node}"

mkdir -p "$out"
stamp=$(date -u +%Y%m%dT%H%M%SZ)
archive="$out/${name}-${stamp}.tar.zst"

sudo systemctl stop "$unit"
trap "sudo systemctl start $unit" EXIT

tar --zstd -cf "$archive" -C "$data" .
sha256sum "$archive" > "$archive.sha256"

ln -sfn "$archive" "$out/${name}-latest.tar.zst"
echo "built $archive"
