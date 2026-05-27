#!/usr/bin/env bash
set -euo pipefail

agent="${1:-codex}"
project_path="${2:-.}"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
source_dir="$repo_root/skills/cabbage-reader"

if [[ ! -f "$source_dir/SKILL.md" ]]; then
  echo "Cannot find source skill at $source_dir" >&2
  exit 1
fi

case "$agent" in
  codex)
    target_root="$HOME/.codex/skills"
    ;;
  claude)
    target_root="$HOME/.claude/skills"
    ;;
  agents)
    target_root="$HOME/.config/agents/skills"
    ;;
  project)
    target_root="$(cd "$project_path" && pwd)/.agents/skills"
    ;;
  *)
    echo "Usage: $0 [codex|claude|agents|project] [project_path]" >&2
    exit 1
    ;;
esac

target="$target_root/cabbage-reader"
mkdir -p "$target_root"
rm -rf "$target"
cp -R "$source_dir" "$target_root/"

echo "Installed cabbage-reader to $target"
