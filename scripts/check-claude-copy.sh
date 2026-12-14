#!/bin/sh
# The Claude directory plugin lives in claude/ (the directory takes only plain files from a
# folder it can scan on its own), so it carries a copy of the skill and the licence.
# The skill copy is the root skill with its web addresses taken out (scripts/claude-skill.sed),
# because the directory's policy check refuses web addresses in a plugin's text.
# Run this after changing either, and before tagging a release: it fails if a copy drifts.
set -eu
cd "$(dirname "$0")/.."
status=0
if ! sed -f scripts/claude-skill.sed skills/saferx/SKILL.md | cmp -s - claude/skills/saferx/SKILL.md; then
  echo "claude/skills/saferx/SKILL.md differs from the root skill: make it again (sed -f scripts/claude-skill.sed skills/saferx/SKILL.md > claude/skills/saferx/SKILL.md)" >&2
  status=1
fi
if grep -nE 'https?://|saferx\.care' claude/skills/saferx/SKILL.md >&2; then
  echo "claude/skills/saferx/SKILL.md still has a web address: add a rule to scripts/claude-skill.sed" >&2
  status=1
fi
if ! cmp -s LICENSE claude/LICENSE; then
  echo "claude/LICENSE differs from LICENSE: copy it again (cp LICENSE claude/LICENSE)" >&2
  status=1
fi
[ "$status" -eq 0 ] && echo "claude/ copies match"
exit "$status"
