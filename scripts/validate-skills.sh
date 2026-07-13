#!/usr/bin/env bash
# validate-skills.sh — check every SKILL.md has valid frontmatter and structure.
# Exits non-zero on any failure. Run before committing.

set -u

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS="$ROOT/skills"
fail=0

REQUIRED_SECTIONS=(
  "## What this addresses"
  "## When to apply"
  "## Instructions"
  "## What NOT to do"
  "## Why it works"
)

if [ ! -d "$SKILLS" ]; then
  echo "✗ no skills/ directory at $SKILLS"
  exit 1
fi

for dir in "$SKILLS"/*/; do
  name="$(basename "$dir")"
  file="$dir/SKILL.md"

  if [ ! -f "$file" ]; then
    echo "✗ $name — missing SKILL.md"; fail=1; continue
  fi

  errs=""

  # Frontmatter must open on line 1 with '---'
  if [ "$(head -1 "$file")" != "---" ]; then
    errs="$errs\n    - frontmatter does not start on line 1"
  fi

  # Required frontmatter keys (within the first 12 lines / the frontmatter block)
  fm="$(awk 'NR==1{next} /^---[[:space:]]*$/{exit} {print}' "$file")"
  for key in name description tags; do
    echo "$fm" | grep -qE "^${key}:" || errs="$errs\n    - frontmatter missing '${key}:'"
  done

  # Declared name must match directory name
  declared="$(echo "$fm" | grep -E '^name:' | head -1 | sed -E 's/^name:[[:space:]]*//')"
  if [ -n "$declared" ] && [ "$declared" != "$name" ]; then
    errs="$errs\n    - name '$declared' != directory '$name'"
  fi

  # Required body sections
  for section in "${REQUIRED_SECTIONS[@]}"; do
    grep -qF "$section" "$file" || errs="$errs\n    - missing section '$section'"
  done

  if [ -n "$errs" ]; then
    echo "✗ $name"; printf "%b\n" "$errs"; fail=1
  else
    echo "✓ $name"
  fi
done

echo
if [ "$fail" -eq 0 ]; then
  echo "All skills valid."
else
  echo "Validation failed."
fi
exit "$fail"
