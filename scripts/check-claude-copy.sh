#!/bin/sh
# The Claude directory plugin lives in claude/ (the directory takes only plain files from a
# folder it can scan on its own), so it carries a copy of the skill and the licence.
# Run this after changing either, and before tagging a release: it fails if a copy drifts.
set -eu
cd "$(dirname "$0")/.."
status=0
for pair in "skills/saferx/SKILL.md claude/skills/saferx/SKILL.md" "LICENSE claude/LICENSE"; do
  set -- $pair
  if ! cmp -s "$1" "$2"; then
    echo "$2 differs from $1: copy it again (cp $1 $2)" >&2
    status=1
  fi
done
[ "$status" -eq 0 ] && echo "claude/ copies match"
exit "$status"
