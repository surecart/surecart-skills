#!/usr/bin/env bash
# SureCart Claude Skills installer
#
# Usage:
#   curl -sSL https://github.com/surecart/surecart-skills/raw/main/install.sh | bash
#   curl -sSL https://.../install.sh | bash -s -- design-to-blocks new-block
#
# Installs into ~/.claude/skills/ and ~/.claude/agents/ — user-scoped, available
# in every project on your machine.

set -euo pipefail

REPO_URL="https://github.com/surecart/surecart-skills"
SKILLS_DIR="$HOME/.claude/skills"
AGENTS_DIR="$HOME/.claude/agents"

ALL_SKILLS=(
	surecart-design-to-blocks
	surecart-design-to-shop-page
	surecart-feature-doc
	surecart-new-block
	surecart-new-endpoint
	surecart-new-integration
)
ALL_AGENTS=(
	surecart-block-builder
	surecart-endpoint-scaffolder
	surecart-integration-builder
)

mkdir -p "$SKILLS_DIR" "$AGENTS_DIR"

# Resolve which skills to install
INSTALL_AGENTS=0
if [ "$#" -eq 0 ]; then
	REQUESTED_SKILLS=("${ALL_SKILLS[@]}")
	INSTALL_AGENTS=1
	echo "Installing all SureCart skills (${#ALL_SKILLS[@]}) and agents (${#ALL_AGENTS[@]})..."
else
	REQUESTED_SKILLS=()
	for arg in "$@"; do
		# Accept both 'design-to-blocks' and 'surecart-design-to-blocks'
		full="surecart-${arg#surecart-}"
		match=0
		for known in "${ALL_SKILLS[@]}"; do
			if [ "$known" = "$full" ]; then
				REQUESTED_SKILLS+=("$full")
				match=1
				break
			fi
		done
		if [ "$match" = "0" ]; then
			echo "warning: unknown skill '$arg' — skipping" >&2
		fi
	done
	if [ "${#REQUESTED_SKILLS[@]}" -eq 0 ]; then
		echo "error: no valid skills requested. Available:" >&2
		for s in "${ALL_SKILLS[@]}"; do echo "  - ${s#surecart-}" >&2; done
		exit 1
	fi
	echo "Installing ${#REQUESTED_SKILLS[@]} skill(s)..."
fi

# Clone shallow into temp dir
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Fetching from $REPO_URL..."
if ! git clone --depth=1 --quiet "${REPO_URL}.git" "$TMP/repo" 2>&1; then
	echo "error: git clone failed. Check your network and that you have git installed." >&2
	exit 1
fi

# Copy skills
for skill in "${REQUESTED_SKILLS[@]}"; do
	src="$TMP/repo/skills/$skill"
	dst="$SKILLS_DIR/$skill"
	if [ -d "$src" ]; then
		rm -rf "$dst"
		cp -R "$src" "$dst"
		echo "  ✓ $skill"
	else
		echo "  ✗ $skill (not found in repo)" >&2
	fi
done

# Copy agents (only in install-all mode)
if [ "$INSTALL_AGENTS" = "1" ]; then
	for agent in "${ALL_AGENTS[@]}"; do
		src="$TMP/repo/agents/$agent.md"
		dst="$AGENTS_DIR/$agent.md"
		if [ -f "$src" ]; then
			cp "$src" "$dst"
			echo "  ✓ $agent (agent)"
		fi
	done
fi

echo
echo "Done. Restart Claude Code to pick up the new skills."
echo "Then run /<skill-name> in any project — e.g., /surecart-design-to-blocks"
