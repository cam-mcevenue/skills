#!/usr/bin/env bash
# Checks how skills under skills/ name each other (see "Modes and lookup" in AGENTS.md):
#   1. every [[name]] matches a skill folder;
#   2. no skill is named in bold, or in backticks followed by "skill";
#   3. a description containing [[ is quoted, since YAML reads a bare [[...]] as a list.
# Exits 1 and prints file:line for each problem.
set -euo pipefail
cd "$(dirname "$0")/.."

names=$(find skills -mindepth 2 -maxdepth 2 -type d -exec basename {} \; | sort -u)
# Skill names that are also plain words, still allowed as bold emphasis.
emphasis='how|why'
fail=0

while IFS=: read -r file line ref; do
  name=${ref#\[\[}
  name=${name%\]\]}
  if ! grep -qxF -- "$name" <<<"$names"; then
    echo "$file:$line: [[${name}]] names no skill folder"
    fail=1
  fi
done < <(grep -rnoE '\[\[[^]]*\]\]' skills || true)

alt=$(grep -vxE "$emphasis" <<<"$names" | paste -sd'|' -)
while IFS= read -r hit; do
  echo "$hit: name the skill as [[name]]"
  fail=1
done < <(grep -rnE "\*\*($alt)\*\*|\`($alt)\` skills?\b" skills || true)

while IFS= read -r hit; do
  echo "$hit: quote a description that contains [["
  fail=1
done < <(grep -rnE '^description: [^"'\''].*\[\[' skills --include=SKILL.md || true)

exit "$fail"
