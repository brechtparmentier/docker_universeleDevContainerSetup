#!/bin/bash
# Draait eenmalig na container-aanmaak.
# [PROJECT] Pas PROJECT_DIR aan naar /workspaces/<jouw-repo-naam>
set -e

PROJECT_DIR="/workspaces/mijn-project" # [PROJECT] aanpassen

echo "→ dependencies installeren..."
cd "$PROJECT_DIR"

# [PROJECT] vervang door jouw setup-commando als je geen pnpm gebruikt
if [ -f "pnpm-lock.yaml" ]; then
  pnpm install
elif [ -f "package-lock.json" ]; then
  npm install
elif [ -f "yarn.lock" ]; then
  yarn install
fi

echo "→ Claude Code instellen voor bypass permissions (veilig in container)..."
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
