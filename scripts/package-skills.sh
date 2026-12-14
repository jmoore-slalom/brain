#!/usr/bin/env bash
# Package skills from .claude/skills into upload-ready zip files.
#
# Usage:  scripts/package-skills.sh <output-dir> [skill-name ...]
#
# With no skill names, every skill in .claude/skills is packaged. Each zip holds
# one folder named for the skill, with SKILL.md at its root, which is the layout
# Claude's skill upload expects (Customize > Skills for individuals, or
# Organization settings > Plugins & skills for owners).
set -euo pipefail

src="$(cd "$(dirname "$0")/.." && pwd)/.claude/skills"
out="${1:-}"
[ -n "$out" ] || { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }
shift || true
mkdir -p "$out"
out="$(cd "$out" && pwd)"

if [ "$#" -gt 0 ]; then names=("$@"); else names=($(ls "$src")); fi

for n in "${names[@]}"; do
  [ -f "$src/$n/SKILL.md" ] || { echo "No SKILL.md for '$n'" >&2; exit 1; }
  rm -f "$out/$n.zip"
  (cd "$src" && python3 -I - "$n" "$out/$n.zip" <<'PY'
import sys,os,zipfile
name,dest=sys.argv[1],sys.argv[2]
with zipfile.ZipFile(dest,'w',zipfile.ZIP_DEFLATED) as z:
    for root,_,files in os.walk(name):
        for f in sorted(files):
            p=os.path.join(root,f)
            if os.path.getsize(p)==0 and f.endswith('.skill'): continue
            z.write(p)
PY
  )
  echo "packaged $out/$n.zip"
done
