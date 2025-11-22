#!/usr/bin/env bash
set -euo pipefail

echo "🔧 Installing FORGE submodule..."

KIT_PATH="dev/forge-kit"
KIT_URL="${1:-"https://github.com/poindexter12/rapid-prototype-agent-forge.git"}"

# Ensure we're in a git repo
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "❌ Not inside a git repository."
  exit 1
fi

# Add submodule
git submodule add -f "$KIT_URL" "$KIT_PATH" || true
git submodule update --init --recursive "$KIT_PATH"

# Bootstrap into current project
bash "$KIT_PATH/scripts/forge_bootstrap.sh" .

echo ""
echo "✅ FORGE installed successfully!"
echo ""
echo "📝 Next steps:"
echo "   1. Edit forge.config.yaml with your project details (or use @anvil)"
echo "   2. Start Claude Code in this directory"
echo "   3. Run: @forge"
echo ""
echo "Would you like to start Claude Code now? (y/n)"
read -r response

if [[ "$response" =~ ^[Yy]$ ]]; then
  echo ""
  echo "🚀 Starting Claude Code..."
  echo ""
  echo "Once Claude Code starts:"
  echo "   1. Type: init"
  echo "   2. Then type: @anvil (to shape your config)"
  echo "   3. Or type: @forge (if you already edited forge.config.yaml)"
  echo ""

  # Check if claude command exists
  if command -v claude &> /dev/null; then
    claude .
  else
    echo "⚠️  Claude Code CLI not found."
    echo "Please start Claude Code manually in this directory."
    echo ""
    echo "To install Claude Code CLI, visit:"
    echo "https://claude.ai/code"
  fi
else
  echo ""
  echo "No problem! When you're ready:"
  echo "   cd $(pwd)"
  echo "   claude ."
  echo "   # Then type: init"
  echo "   # Then type: @anvil (to shape your config)"
  echo "   # Or type: @forge (if you already edited forge.config.yaml)"
fi
