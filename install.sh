#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${XIANGWEI_SKILL_REPO_URL:-https://github.com/Rushiing/xiangwei}"
REF="${XIANGWEI_SKILL_REF:-main}"
SKILL_NAME="xiangwei-story"

tmp_dir="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

archive_url="${REPO_URL%/}/archive/refs/heads/${REF}.tar.gz"

echo "Installing ${SKILL_NAME} from ${REPO_URL}#${REF}..."
curl -fsSL "$archive_url" -o "$tmp_dir/skill.tar.gz"
tar -xzf "$tmp_dir/skill.tar.gz" -C "$tmp_dir"

src_dir="$(find "$tmp_dir" -maxdepth 2 -type f -name SKILL.md -print -quit | xargs dirname)"
if [[ ! -f "$src_dir/SKILL.md" ]]; then
  echo "Could not find SKILL.md in downloaded archive." >&2
  exit 1
fi

install_one() {
  local dest_root="$1"
  local dest_dir="${dest_root}/${SKILL_NAME}"
  mkdir -p "$dest_root"
  rm -rf "$dest_dir"
  mkdir -p "$dest_dir"
  cp -R "$src_dir"/. "$dest_dir"/
  echo "Installed to $dest_dir"
}

install_one "$HOME/.codex/skills"

if [[ -d "$HOME/.claude" ]]; then
  install_one "$HOME/.claude/skills"
else
  echo "Skipped Claude Code install because ~/.claude does not exist."
fi

echo "Done. Try: 我累了"
