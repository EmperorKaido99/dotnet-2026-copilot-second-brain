#!/usr/bin/env bash
# Install Copilot instructions, agents, prompts, and official .NET skills into a project.
#
# Usage: scripts/install-skills.sh <project-dir> [plugin ...]
# Default plugins: dotnet dotnet-aspnetcore dotnet-data dotnet-test
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGINS_DIR="$ROOT/official/dotnet-skills/plugins"

if [ $# -lt 1 ]; then
  echo "Usage: $0 <project-dir> [plugin ...]" >&2
  exit 1
fi

TARGET="$1"
shift
[ -d "$TARGET" ] || { echo "Not a directory: $TARGET" >&2; exit 1; }

if [ $# -gt 0 ]; then
  PLUGINS=("$@")
else
  PLUGINS=(dotnet dotnet-aspnetcore dotnet-data dotnet-test)
fi

GH="$TARGET/.github"
mkdir -p "$GH/agents" "$GH/instructions" "$GH/prompts" "$GH/skills"

if [ -e "$GH/copilot-instructions.md" ]; then
  echo "Keeping existing .github/copilot-instructions.md"
else
  cp "$ROOT/.github/copilot-instructions.md" "$GH/copilot-instructions.md"
  echo "Installed .github/copilot-instructions.md"
fi

cp -n "$ROOT"/.github/agents/*.md "$GH/agents/" 2>/dev/null || true
cp -n "$ROOT"/.github/instructions/*.md "$GH/instructions/" 2>/dev/null || true
cp -n "$ROOT"/.github/prompts/*.md "$GH/prompts/" 2>/dev/null || true

count=0
for plugin in "${PLUGINS[@]}"; do
  if [ ! -d "$PLUGINS_DIR/$plugin/skills" ]; then
    echo "Skipping unknown plugin: $plugin" >&2
    continue
  fi
  for skill in "$PLUGINS_DIR/$plugin"/skills/*/; do
    name="$(basename "$skill")"
    rm -rf "$GH/skills/$name"
    cp -r "$skill" "$GH/skills/$name"
    count=$((count + 1))
  done
done

echo "Installed $count skills into $GH/skills"
