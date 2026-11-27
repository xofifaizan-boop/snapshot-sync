#!/usr/bin/env bash
# Refuse to publish anything stale or unhashed, then expose the directory.
set -euo pipefail

dir="${1:?usage: verify.sh <snapshot-dir>}"
port="${2:-8080}"

shopt -s nullglob
for f in "$dir"/*.tar.zst; do
  [[ -f "$f.sha256" ]] || { echo "missing checksum: $f"; exit 1; }
  sha256sum -c "$f.sha256" --quiet
done

cd "$dir" && exec python3 -m http.server "$port"
