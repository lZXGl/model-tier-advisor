#!/usr/bin/env sh
set -eu

REPO_RAW="https://raw.githubusercontent.com/lZXGl/model-tier-advisor/main/SKILL.md"
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || pwd)"
INSTALLED=0

install_to() {
  target="$1/skills/model-tier-advisor"
  mkdir -p "$target"
  if [ -f "$SCRIPT_DIR/SKILL.md" ]; then
    cp "$SCRIPT_DIR/SKILL.md" "$target/SKILL.md"
  else
    curl -fsSL "$REPO_RAW" -o "$target/SKILL.md"
  fi
  echo "Installed: $target/SKILL.md"
  INSTALLED=$((INSTALLED + 1))
}

if [ "${1:-}" != "" ]; then
  install_to "$1"
  exit 0
fi

for dir in "$HOME/.claude" "$HOME/.codex" "$HOME/.opencode" "$HOME/.agents"; do
  [ -d "$dir" ] && install_to "$dir"
done

if [ "$INSTALLED" -eq 0 ]; then
  install_to "$HOME/.agents"
fi
