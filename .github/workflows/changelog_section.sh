#!/usr/bin/env bash

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "::error::Usage: changelog_section.sh <version> [changelog]" >&2
  exit 1
fi

VERSION="$1"
CHANGELOG="${2:-CHANGELOG.md}"

# Print the body of '## [VERSION]' up to the next '## [' heading or link references.
SECTION=$(awk -v h="## [$VERSION]" '
  index($0, "## [") == 1 { found = (index($0, h) == 1); next }
  /^\[[^]]+\]: / { found = 0 }
  found
' "$CHANGELOG")

if ! grep -q '^- ' <<< "$SECTION"; then
  echo "::error::$CHANGELOG has no '## [$VERSION]' section with at least one '- ' entry." >&2
  exit 1
fi

printf '%s\n' "$SECTION"
