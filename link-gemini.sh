#!/usr/bin/env bash
# Link every skill in this repo into the folders Antigravity and Gemini CLI read.
# Rerun after adding, renaming or removing a skill.
#   ~/.gemini/config/skills  Antigravity (App, IDE and CLI)
#   ~/.agents/skills         Gemini CLI
# Both scan one level deep, so each skill is linked flat by its folder name.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
skills="$repo/skills"

# Every folder under skills/ that holds a SKILL.md, at any depth.
found=()
while IFS= read -r f; do found+=("$(dirname "$f")"); done \
  < <(find "$skills" -name SKILL.md -not -path '*/node_modules/*' | sort)

if [ ${#found[@]} -eq 0 ]; then echo "no skills found under $skills"; exit 1; fi

# Skill names must be unique, because the links are flat.
dupes="$(for s in "${found[@]}"; do basename "$s"; done | sort | uniq -d)"
if [ -n "$dupes" ]; then echo "duplicate skill names, rename one of each: $dupes"; exit 1; fi

for dir in ~/.gemini/config/skills ~/.agents/skills; do
  mkdir -p "$dir"

  # Remove links into this repo whose skill no longer exists.
  for dest in "$dir"/*; do
    if [ -L "$dest" ] && [ ! -e "$dest" ]; then
      case "$(readlink "$dest")" in
        "$repo"/*) rm "$dest"; echo "removed stale $dest" ;;
      esac
    fi
  done

  for s in "${found[@]}"; do
    dest="$dir/$(basename "$s")"
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then echo "skipping $dest (not a link)"; continue; fi
    ln -sfn "$s" "$dest"
    echo "linked $dest"
  done
done
