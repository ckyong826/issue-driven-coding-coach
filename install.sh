#!/usr/bin/env sh
set -eu

SKILL_NAME="own-your-code"
LEGACY_SKILL_NAME="issue-driven-coding-coach"
RAW_URL="https://raw.githubusercontent.com/ckyong826/issue-driven-coding-coach/main/skills/${SKILL_NAME}/SKILL.md"
TARGET_DIR=""
PROJECT_MODE=0

usage() {
  cat <<EOF
Install the ${SKILL_NAME} Agent Skill.

Usage:
  sh install.sh [options]

Options:
  --target <dir>   Install into a specific skills directory (e.g. ~/.claude/skills)
  --project        Install into ./.agents/skills/${SKILL_NAME} in the current directory
  -h, --help       Show this help message

Without options, the script installs into every detected agent skills directory
(~/.agents/skills, ~/.claude/skills, ~/.codex/skills, ~/.gemini/skills), or
defaults to ~/.agents/skills if none exist yet.
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --target)
      shift
      [ $# -gt 0 ] || { echo "Error: --target requires a directory path" >&2; exit 1; }
      TARGET_DIR="$1"
      ;;
    --project)
      PROJECT_MODE=1
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

TMP_FILE="$(mktemp)"
cleanup() {
  rm -f "$TMP_FILE"
}
trap cleanup EXIT

LOCAL_SKILL="./skills/${SKILL_NAME}/SKILL.md"
if [ -f "$LOCAL_SKILL" ]; then
  cp "$LOCAL_SKILL" "$TMP_FILE"
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "$RAW_URL" -o "$TMP_FILE"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP_FILE" "$RAW_URL"
else
  echo "Error: curl or wget is required to download SKILL.md" >&2
  exit 1
fi

install_to() {
  base_dir="$1"
  dest_dir="${base_dir}/${SKILL_NAME}"
  mkdir -p "$dest_dir"
  cp "$TMP_FILE" "${dest_dir}/SKILL.md"
  echo "Installed ${SKILL_NAME} -> ${dest_dir}/SKILL.md"
  legacy_dir="${base_dir}/${LEGACY_SKILL_NAME}"
  if [ -e "$legacy_dir" ] || [ -L "$legacy_dir" ]; then
    echo "Warning: previous skill found at $legacy_dir. Back up or remove it from active skills using its original installer to avoid duplicate coaching." >&2
  fi
}

if [ "$PROJECT_MODE" -eq 1 ]; then
  install_to "./.agents/skills"
  exit 0
fi

if [ -n "$TARGET_DIR" ]; then
  install_to "$TARGET_DIR"
  exit 0
fi

INSTALLED=0
for dir in "$HOME/.agents" "$HOME/.claude" "$HOME/.codex" "$HOME/.gemini"; do
  if [ -d "$dir" ]; then
    install_to "${dir}/skills"
    INSTALLED=1
  fi
done

if [ "$INSTALLED" -eq 0 ]; then
  install_to "$HOME/.agents/skills"
fi
