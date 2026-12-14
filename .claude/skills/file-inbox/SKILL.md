---
name: file-inbox
description: Sort items in inbox/ into projects, areas, resources, people, decisions or the daily log. Use when the user says "process inbox", "clean up inbox", "file my notes", or during weekly review.
---

# File inbox

1. List every note in `inbox/` (ignore `.gitkeep`). If empty, say so and stop.
2. For each note decide the destination using the rules in `CLAUDE.md` ("Where things go"):
   - Task or update for a project → append to that project's README (Next actions or Log)
   - Reference or research → `resources/<topic>.md` (append to an existing topic note when one fits)
   - About a person → `people/<name>.md`
   - A decision → `decisions/` from the template
   - A thing that happened → the right daily note
   - No longer relevant → `archive/`
3. Move or merge, preserving the original text. Use `git mv` when moving a whole file so history is kept. Update front matter tags and add links.
4. If the destination is genuinely unclear, leave the note in the inbox and list it for the user instead of guessing.
5. Commit: `File inbox: N items`.
6. Reply with a short table: item, destination. Then list anything left.
