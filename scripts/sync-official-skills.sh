#!/usr/bin/env bash
# Re-clone dotnet/skills, replace official/dotnet-skills, and rebuild the catalog.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/official/dotnet-skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

git clone --depth 1 https://github.com/dotnet/skills "$TMP/skills"
COMMIT="$(git -C "$TMP/skills" log -1 --format='%h')"
DATE="$(git -C "$TMP/skills" log -1 --format='%cs')"

rm -rf "$DEST"
mkdir -p "$DEST"
cp -r "$TMP/skills/plugins" "$DEST/plugins"
cp "$TMP/skills/LICENSE" "$DEST/LICENSE"

# Keep the recorded commit in UPSTREAM.md current.
if [ -f "$ROOT/official/UPSTREAM.md" ]; then
  sed -i.bak -E "s/^(- Commit: ).*/\1$COMMIT ($DATE)/" "$ROOT/official/UPSTREAM.md"
  rm -f "$ROOT/official/UPSTREAM.md.bak"
fi

python3 "$ROOT/scripts/build-catalog.py"
echo "Synced dotnet/skills at $COMMIT ($DATE)"
