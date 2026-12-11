#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GEMINI_ROOT="$HOME/.gemini"
SKILLS_DEST="$GEMINI_ROOT/config/skills"
AGENTS_DEST="$GEMINI_ROOT/AGENTS.md"
SOURCE_SKILLS="$SCRIPT_DIR/skills"
SOURCE_AGENTS="$SCRIPT_DIR/rules/AGENTS.md"

mkdir -p "$SKILLS_DEST"

for dir in "$SOURCE_SKILLS"/*/; do
  name="$(basename "$dir")"
  rm -rf "$SKILLS_DEST/$name"
  cp -R "$dir" "$SKILLS_DEST/$name"
  echo "Installed skill: $name -> $SKILLS_DEST/$name"
done

if [ ! -f "$AGENTS_DEST" ]; then
  cp "$SOURCE_AGENTS" "$AGENTS_DEST"
  echo "Installed global rules: $AGENTS_DEST"
else
  if grep -q "Global Frontend Intelligence Rules" "$AGENTS_DEST"; then
    echo "Global Frontend Intelligence Rules already present in $AGENTS_DEST (skipped)."
  else
    printf "\n\n" >> "$AGENTS_DEST"
    cat "$SOURCE_AGENTS" >> "$AGENTS_DEST"
    echo "Appended Global Frontend Intelligence Rules to existing $AGENTS_DEST"
  fi
fi

echo ""
echo "Done! Start a new Antigravity conversation to activate the skills."
