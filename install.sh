#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.agents/skills" "$HOME/.gemini/config/skills"

cp "$SCRIPT_DIR/GEMINI.md" "$HOME/.gemini/GEMINI.md"

for dir in "$SCRIPT_DIR/skills"/*; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  rm -rf "$HOME/.agents/skills/$name"
  cp -R "$dir" "$HOME/.agents/skills/$name"
  ln -sfn "../../../.agents/skills/$name" "$HOME/.gemini/config/skills/$name"
done

echo "Restored GEMINI.md and $(ls -1 "$SCRIPT_DIR/skills" | wc -l | tr -d ' ') skills to ~/.agents/skills and ~/.gemini/config/skills."
