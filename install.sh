#!/usr/bin/env bash
# Install the DOS Window skill globally for your user:
#   Claude Code -> ~/.claude/skills/dos-window
#   Codex       -> ~/.codex/skills/dos-window
# Usage: ./install.sh            (install for both)
#      ./install.sh claude     (Claude Code only)
#      ./install.sh codex      (Codex only)
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$ROOT/dos-window"
[ -f "$SRC/SKILL.md" ] || { echo "SKILL.md not found in $SRC" >&2; exit 1; }
TARGET="${1:-all}"
case "$TARGET" in
  all|claude|codex) ;;
  *) printf 'Usage: %s [all|claude|codex]\n' "$0" >&2; exit 2 ;;
esac

install_to() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ]; then
    local archive bak
    archive="$(dirname "$(dirname "$dest")")/skill-backups"
    mkdir -p "$archive"
    bak="$(mktemp -d "$archive/dos-window-$(date +%Y%m%d-%H%M%S).XXXXXX")"
    mv "$dest" "$bak/dos-window"
    echo "  previous version moved to $bak"
  fi
  mkdir -p "$dest"
  cp -R "$SRC/SKILL.md" "$SRC/assets" "$SRC/references" "$dest/"
  echo "  ok -> $dest"
}

if [ "$TARGET" = "all" ] || [ "$TARGET" = "claude" ]; then
  echo "Claude Code:"
  install_to "$HOME/.claude/skills/dos-window"
fi

if [ "$TARGET" = "all" ] || [ "$TARGET" = "codex" ]; then
  echo "Codex:"
  install_to "${CODEX_HOME:-$HOME/.codex}/skills/dos-window"
fi

echo "Done. Restart Claude Code / Codex to load the skill."
