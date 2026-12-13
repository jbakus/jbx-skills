#!/usr/bin/env bash
# Link every skill into the folders Antigravity and Gemini CLI read.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
for dir in ~/.gemini/config/skills ~/.agents/skills; do
  mkdir -p "$dir"
  for s in "$repo"/plugins/my-skills/skills/*/; do
    s="${s%/}"; dest="$dir/$(basename "$s")"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then echo "skipping $dest"; continue; fi
    ln -sfn "$s" "$dest"
    echo "linked $dest"
  done
done
