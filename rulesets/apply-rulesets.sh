#!/usr/bin/env bash
# Apply the rulesets in this folder to a repository using the GitHub CLI.
#
# Usage:
#   ./apply-rulesets.sh owner/repository                 # apply every *.json here
#   ./apply-rulesets.sh owner/repository file1.json ...  # apply only the given files
#
# Requires: gh (authenticated) and admin permission on the target repository.
# If a ruleset with the same name already exists, GitHub returns an error;
# delete or rename the existing one first.

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 owner/repository [ruleset.json ...]" >&2
  exit 1
fi

repo="$1"
shift

dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -gt 0 ]; then
  files=("$@")
else
  files=("$dir"/*.json)
fi

for file in "${files[@]}"; do
  echo "Applying $(basename "$file") to $repo"
  gh api --method POST "repos/$repo/rulesets" --input "$file" > /dev/null
done

echo "Done."
