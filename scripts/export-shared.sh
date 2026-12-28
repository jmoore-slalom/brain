#!/usr/bin/env bash
# Build a clean, shareable copy of this brain: skills, setup guide, templates and
# helper scripts, with none of the personal notes and no Git history.
#
# Usage:  scripts/export-shared.sh <target-dir> [--include-archive]
#
# The target directory must not exist or must be empty. The result is a new Git
# repository with one commit, ready to push to a new repo that you mark as a
# template on GitHub.
#
# Optional: list words that must not appear in the export (client names, for
# example), one per line, in scripts/export-denylist.txt. The script stops and
# lists every match.
set -euo pipefail

src="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:-}"
include_archive=0
[ "${2:-}" = "--include-archive" ] && include_archive=1

if [ -z "$target" ]; then
  sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
  exit 1
fi

if [ -e "$target" ] && [ -n "$(ls -A "$target" 2>/dev/null)" ]; then
  echo "Target $target exists and is not empty. Choose a new folder." >&2
  exit 1
fi
mkdir -p "$target"
target="$(cd "$target" && pwd)"

copy() {  # copy a file or folder if it exists, keeping the relative path
  local p="$1"
  [ -e "$src/$p" ] || return 0
  mkdir -p "$target/$(dirname "$p")"
  cp -R "$src/$p" "$target/$p"
}

# What is shared
copy .claude/skills
copy setup-guide
copy templates
copy .github
copy .gitignore
copy .gitattributes
copy README.md
copy CLAUDE.md
copy resources/tag-vocabulary.md
copy scripts/new-daily.sh
copy scripts/package-skills.sh
# A blank priorities note for the new owner, not yours
sed "s/{{date}}/$(date +%F)/g" "$src/templates/active-priorities.md" > "$target/active-priorities.md"
[ "$include_archive" -eq 1 ] && copy archive/skills

# Fresh upload-ready zips of every shared skill, built from the source skills
"$src/scripts/package-skills.sh" "$target/dist/skills" >/dev/null

# Empty note folders so the structure is intact
for d in inbox daily projects areas resources people meetings decisions archive; do
  mkdir -p "$target/$d"
  [ -e "$target/$d/.gitkeep" ] || touch "$target/$d/.gitkeep"
done

# Reset the owner profile in CLAUDE.md
python3 -I - "$target/CLAUDE.md" <<'PY'
import sys,re
p=sys.argv[1]
t=open(p,encoding='utf-8').read()
marker="## Owner profile (edit me)"
i=t.find(marker)
if i!=-1:
    t=t[:i]+marker+"""

- Name: TODO
- Role / work: TODO
- Current focus areas: TODO
- Preferred tags: see `resources/tag-vocabulary.md`
"""
open(p,'w',encoding='utf-8').write(t)
PY

# Denylist check
deny="$src/scripts/export-denylist.txt"
if [ -s "$deny" ]; then
  hits=0
  while IFS= read -r term; do
    [ -z "$term" ] && continue
    case "$term" in \#*) continue ;; esac
    rc=0
    grep -rIniF --exclude-dir=.git -e "$term" "$target" || rc=$?
    if [ "$rc" -eq 0 ]; then hits=1; elif [ "$rc" -ne 1 ]; then echo "grep failed (exit $rc) while checking '$term'" >&2; exit 3; fi
  done < "$deny"
  if [ "$hits" -eq 1 ]; then
    echo "Denylisted terms found above. Export left at $target. Fix and re-run into a new folder." >&2
    exit 2
  fi
fi

# Fresh repository, no history
cd "$target"
git init -q -b main
git add -A
git -c user.name="Brain Export" -c user.email="brain@example.com" commit -q -m "Initial commit: shared brain template"

echo "Clean copy ready at $target"
echo "Skills:  $(ls .claude/skills | wc -l)"
echo "Next:    create an empty repo, then:"
echo "         cd $target && git remote add origin <url> && git push -u origin main"
echo "         Mark the repo as a Template repository in its GitHub settings."
