#!/usr/bin/env bash
# Install the brain skills for Claude Code.
#
#   ./install.sh            -> ~/.claude/skills/   (every workspace on this machine)
#   ./install.sh --project  -> ./.claude/skills/   (only the current folder)
#   add --force to replace skills that are already installed
#
# Then open Claude Code in your workspace and run /brain-init.

set -e
here=$(cd "$(dirname "$0")" && pwd)
dest="$HOME/.claude/skills"
force=0
for arg in "$@"; do
  case "$arg" in
    --project) dest="$(pwd)/.claude/skills" ;;
    --force) force=1 ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

mkdir -p "$dest"
for skill in "$here"/skills/*/; do
  name=$(basename "$skill")
  if [ -e "$dest/$name" ] && [ "$force" -ne 1 ]; then
    echo "skip     $name (already installed; use --force to replace)"
    continue
  fi
  rm -rf "${dest:?}/$name"
  cp -R "$skill" "$dest/$name"
  echo "install  $name -> $dest/$name"
done
chmod +x "$dest/brain/scripts/map-check" 2>/dev/null || true
echo
echo "Done. In your workspace, start Claude Code and run /brain-init."
