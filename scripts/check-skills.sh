#!/usr/bin/env bash
# Fails if the skills listed in the root README and the skills in the plugins differ.
#
# Usage: ./scripts/check-skills.sh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

actual=$(ls -d made-to-order/skills/*/SKILL.md experimental/*/skills/*/SKILL.md | LC_ALL=C sort)
listed=$(sed -n 's/^| \[`[^`]*`\](\([^)]*\/SKILL\.md\)) |.*/\1/p' README.md | LC_ALL=C sort)

missing=$(LC_ALL=C comm -23 <(echo "$actual") <(echo "$listed"))
stale=$(LC_ALL=C comm -13 <(echo "$actual") <(echo "$listed"))

if [ -n "$missing" ]; then printf 'Not listed in README.md:\n%s\n' "$missing" >&2; fi
if [ -n "$stale" ]; then printf 'Listed in README.md, but missing or listed twice:\n%s\n' "$stale" >&2; fi
if [ -n "$missing$stale" ]; then exit 1; fi

echo "README.md lists all $(echo "$actual" | wc -l | tr -d ' ') skills."
