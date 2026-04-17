#!/usr/bin/env bash
# Draait eenmalig na container-aanmaak.
# [PROJECT] Pas PROJECT_DIR aan naar /workspaces/<jouw-repo-naam>
set -euo pipefail

PROJECT_DIR="${WORKSPACE_FOLDER:-$(pwd)}"

echo "→ workspace: $PROJECT_DIR"
cd "$PROJECT_DIR"

echo "→ dependencies installeren..."
if [ -f "pnpm-lock.yaml" ]; then
  pnpm install
elif [ -f "package-lock.json" ]; then
  npm install
elif [ -f "yarn.lock" ]; then
  yarn install
else
  echo "→ geen lockfile gevonden, skip install"
fi

echo "→ SSH agent check..."
if [ -n "${SSH_AUTH_SOCK:-}" ] && [ -S "${SSH_AUTH_SOCK}" ]; then
  echo "→ SSH_AUTH_SOCK beschikbaar op ${SSH_AUTH_SOCK}"
  ssh-add -l || true
else
  echo "→ waarschuwing: geen bruikbare SSH agent socket zichtbaar"
fi

echo "→ Claude Code instellen voor bypass permissions..."
mkdir -p "$HOME/.claude"
cat > "$HOME/.claude/settings.json" << 'EOF'
{
  "permissions": {
    "defaultMode": "bypassPermissions"
  },
  "effortLevel": "high"
}
EOF

echo "✓ devcontainer klaar"
