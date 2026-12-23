#!/usr/bin/env bash
# Link the pi config in this repo into ~/.pi/agent.
# Safe to re-run. Existing files are moved to a backup, never overwritten.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
agent_dir="$HOME/.pi/agent"
timestamp="$(date +%Y%m%d-%H%M%S)"

mkdir -p "$agent_dir"

for name in skills prompts mcp.json; do
  source="$repo_dir/pi/$name"
  target="$agent_dir/$name"

  if [[ ! -e "$source" ]]; then
    echo "error: $source not found" >&2
    exit 1
  fi

  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    echo "ok      $target"
    continue
  fi

  if [[ -e "$target" || -L "$target" ]]; then
    backup="$target.backup-$timestamp"
    if [[ -e "$backup" || -L "$backup" ]]; then
      echo "error: $backup already exists" >&2
      exit 1
    fi
    mv "$target" "$backup"
    echo "backup  $backup"
  fi

  ln -s "$source" "$target"
  echo "linked  $target -> $source"
done
