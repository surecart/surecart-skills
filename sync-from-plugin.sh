#!/usr/bin/env bash
# Mirror skills + agents from the SureCart plugin's .claude/ directory into this repo.
# Run before each release tag.
#
# Override the plugin path with $SURECART_PLUGIN:
#   SURECART_PLUGIN=/path/to/surecart ./sync-from-plugin.sh

set -euo pipefail

PLUGIN_DIR="${SURECART_PLUGIN:-$HOME/LocalSites/app/public/wp-content/plugins/surecart}"

if [ ! -d "$PLUGIN_DIR/.claude" ]; then
	echo "error: SureCart plugin not found at $PLUGIN_DIR" >&2
	echo "Set \$SURECART_PLUGIN to override." >&2
	exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SKILLS=(
	surecart-design-to-blocks
	surecart-design-to-shop-page
	surecart-feature-doc
	surecart-new-block
	surecart-new-endpoint
	surecart-new-integration
)
AGENTS=(
	surecart-block-builder
	surecart-endpoint-scaffolder
	surecart-integration-builder
)

echo "Syncing from: $PLUGIN_DIR/.claude/"
echo "Syncing into: $REPO_DIR/"
echo

mkdir -p "$REPO_DIR/skills" "$REPO_DIR/agents"

for skill in "${SKILLS[@]}"; do
	src="$PLUGIN_DIR/.claude/skills/$skill"
	dst="$REPO_DIR/skills/$skill"
	if [ -d "$src" ]; then
		rm -rf "$dst"
		rsync -a --exclude='.DS_Store' --exclude='__pycache__' "$src/" "$dst/"
		echo "  ✓ $skill"
	else
		echo "  ✗ $skill (missing in plugin)" >&2
	fi
done

for agent in "${AGENTS[@]}"; do
	src="$PLUGIN_DIR/.claude/agents/$agent.md"
	dst="$REPO_DIR/agents/$agent.md"
	if [ -f "$src" ]; then
		cp "$src" "$dst"
		echo "  ✓ $agent (agent)"
	else
		echo "  ✗ $agent (missing in plugin)" >&2
	fi
done

echo
echo "Done. Review with 'git diff' and commit."
