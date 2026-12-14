#!/usr/bin/env bash
# Create today's daily note from the template if it does not exist.
# Usage: scripts/new-daily.sh [YYYY-MM-DD]
set -euo pipefail
cd "$(dirname "$0")/.."

d="${1:-$(date +%F)}"
year="${d%%-*}"
weekday="$(date -d "$d" +%A)"
out="daily/$year/$d.md"

if [ -e "$out" ]; then
  echo "$out already exists"
  exit 0
fi

mkdir -p "daily/$year"
sed -e "s/{{date}}/$d/g" -e "s/{{weekday}}/$weekday/g" templates/daily.md > "$out"
echo "Created $out"
