#!/usr/bin/env sh
set -eu

REPO_URL="https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/SKILL.md"
SKILL_NAME="model-tier-advisor"
SCRIPT_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd || pwd)"
LOCAL_SKILL="${SCRIPT_DIR}/SKILL.md"

TARGETS=""
if [ "$#" -ge 1 ] && [ -n "$1" ]; then
  TARGETS="$1/skills/${SKILL_NAME}"
else
  for base in \
    "$HOME/.gemini/config" \
    "$HOME/.claude" \
    "$HOME/.codex" \
    "$HOME/.opencode" \
    "$HOME/.agents"
  do
    if [ -d "$base" ]; then
      TARGETS="${TARGETS}${TARGETS:+ }${base}/skills/${SKILL_NAME}"
    fi
  done
  if [ -z "$TARGETS" ]; then
    TARGETS="$HOME/.agents/skills/${SKILL_NAME}"
  fi
fi

SRC_FILE=""
TMP_FILE=""
if [ -f "$LOCAL_SKILL" ]; then
  SRC_FILE="$LOCAL_SKILL"
else
  TMP_FILE="$(mktemp)"
  trap 'rm -f "$TMP_FILE"' EXIT
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$REPO_URL" -o "$TMP_FILE"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TMP_FILE" "$REPO_URL"
  else
    echo "Error: curl or wget is required to download SKILL.md." >&2
    exit 1
  fi
  SRC_FILE="$TMP_FILE"
fi

for dest in $TARGETS; do
  mkdir -p "$dest"
  cp "$SRC_FILE" "${dest}/SKILL.md"
  echo "Installed: ${dest}/SKILL.md"
done

echo "Next: ask your agent to discover your live available models and thinking levels and configure model-tier-advisor."
echo "Prompt: Discover my live available models and thinking levels and configure model-tier-advisor"
