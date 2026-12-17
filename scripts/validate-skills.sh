#!/usr/bin/env bash
# Validate skill packages under skills/: SKILL.md frontmatter and UI metadata.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
status=0
found=0

fail() {
  echo "error: $1" >&2
  status=1
}

for dir in "$root"/skills/*/; do
  [ -d "$dir" ] || continue
  found=1
  name="$(basename "$dir")"
  skill="$dir/SKILL.md"

  if [ ! -f "$skill" ]; then
    fail "$name: SKILL.md is missing"
    continue
  fi
  if ! printf '%s' "$name" | grep -Eq '^[a-z0-9][a-z0-9-]*$'; then
    fail "$name: directory name must be lowercase kebab-case"
  fi
  if [ "$(sed -n '1p' "$skill")" != "---" ]; then
    fail "$name: SKILL.md must start with frontmatter"
    continue
  fi
  frontmatter="$(awk 'NR>1 && /^---$/ {exit} NR>1 {print}' "$skill")"
  fm_name="$(printf '%s\n' "$frontmatter" | sed -n 's/^name: *//p' | head -n 1)"
  if [ "$fm_name" != "$name" ]; then
    fail "$name: frontmatter name '$fm_name' must match the directory name"
  fi
  if ! printf '%s\n' "$frontmatter" | grep -Eq '^description: *\S'; then
    fail "$name: frontmatter description is missing"
  fi
  if [ ! -f "$dir/agents/openai.yaml" ]; then
    fail "$name: agents/openai.yaml is missing"
  elif ! grep -Eq 'display_name:|short_description:' "$dir/agents/openai.yaml"; then
    fail "$name: agents/openai.yaml needs display_name and short_description"
  fi
done

if [ "$found" -eq 0 ]; then
  fail "no skills found under skills/"
fi
exit "$status"
