#!/usr/bin/env bash
set -euo pipefail

TARGET_REPO="${1:-.}"
KIT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "⚙️  Bootstrapping FORGE into: $TARGET_REPO"

mkdir -p "$TARGET_REPO/.claude/agents"

# Copy agent files
cp "$KIT_DIR/.claude/agents/forge.mdc" \
   "$TARGET_REPO/.claude/agents/forge.mdc"
cp "$KIT_DIR/.claude/agents/anvil.mdc" \
   "$TARGET_REPO/.claude/agents/anvil.mdc"

# Copy config
if [ ! -f "$TARGET_REPO/forge.config.yaml" ]; then
  cp "$KIT_DIR/templates/forge.config.yaml" \
     "$TARGET_REPO/forge.config.yaml"
  echo "Created forge.config.yaml"
fi

echo "🔥 FORGE bootstrapped successfully."
