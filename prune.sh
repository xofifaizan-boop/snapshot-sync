#!/usr/bin/env bash
# Keep the newest N full snapshots, drop older ones and their checksums.
set -euo pipefail

dir="${1:?usage: prune.sh <dir> [keep]}"
keep="${2:-3}"

find "$dir" -name '*.tar.zst' -printf '%T@ %p\n' \
  | sort -rn | tail -n +$((keep + 1)) | cut -d' ' -f2- \
  | while read -r f; do rm -f "$f" "$f.sha256"; done
