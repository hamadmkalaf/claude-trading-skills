#!/usr/bin/env bash
# Installs trading skills globally to ~/.claude/skills/
# Run from anywhere inside the cloned repo:  bash install_skills.sh

set -euo pipefail

SKILLS=(
  sector-analyst
  breadth-chart-analyst
  us-stock-analysis
  market-breadth-analyzer
  theme-detector
  scenario-analyzer
  options-strategy-advisor
)

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"
DEST="$HOME/.claude/skills"

echo "Installing trading skills to $DEST ..."
mkdir -p "$DEST"

for skill in "${SKILLS[@]}"; do
  src="$SKILLS_SRC/$skill"
  if [ -d "$src" ]; then
    cp -r "$src" "$DEST/"
    echo "  ✓ $skill"
  else
    echo "  ✗ $skill — source not found at $src"
  fi
done

echo ""
echo "Done. Restart Claude Code to load the new skills."
