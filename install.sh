#!/bin/bash
# Symlink every skill in this repo into ~/.claude/skills so Claude Code picks them up.
# Idempotent: re-running updates existing links. Pass --uninstall to remove them.

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="$HOME/.claude/skills"
mkdir -p "$TARGET_DIR"

UNINSTALL=false
[ "$1" = "--uninstall" ] && UNINSTALL=true

count=0
# Every directory containing a SKILL.md is a skill, so this auto-discovers all 21:
# the 4 higgsfield-* skills, the 15 in skills/seedance/, and the 2 director skills
# (seedance-director-shotlist, seedance-director). Skip zh-CN translation subfolders.
while IFS= read -r skill_md; do
  skill_dir="$(dirname "$skill_md")"
  case "$skill_dir" in */zh-CN*) continue ;; esac

  # Skill name comes from the SKILL.md frontmatter, falling back to the dir name.
  name="$(sed -n 's/^name:[[:space:]]*//p' "$skill_md" | head -1)"
  [ -z "$name" ] && name="$(basename "$skill_dir")"

  link="$TARGET_DIR/$name"
  if $UNINSTALL; then
    if [ -L "$link" ]; then rm "$link"; echo "removed  $name"; fi
  else
    if [ -e "$link" ] && [ ! -L "$link" ]; then
      echo "SKIP     $name (a real directory already exists at $link)"
      continue
    fi
    ln -sfn "$skill_dir" "$link"
    echo "linked   $name"
  fi
  count=$((count + 1))
done < <(find "$REPO_DIR/skills" -name SKILL.md)

if $UNINSTALL; then
  echo "Done. $count skills removed."
else
  echo "Done. $count skills linked into $TARGET_DIR."
  echo "Open Claude Code anywhere and the skills are live."
fi
