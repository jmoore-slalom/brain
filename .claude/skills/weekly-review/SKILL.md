---
name: weekly-review
description: Run the weekly review: summarize the week from daily notes, process the inbox, check projects and open tasks, and plan next week. Use when the user says "weekly review", "review my week", or "plan next week".
---

# Weekly review

1. Determine the week (Monday to Sunday, or ending today) and its ISO label, e.g. `2026-W51`.
2. Read that week's daily notes in `daily/YYYY/` and meetings in `meetings/YYYY/`.
3. Create `daily/YYYY/YYYY-Www-review.md` from `templates/weekly-review.md`.
4. Fill **What got done** from the logs, **What did not** from carried-forward unchecked items, and **Wins / lessons** from "Learned / notes".
5. Run the `file-inbox` skill and record counts processed and left.
6. Scan `projects/*/README.md` for `status: active`. For each, fill the table: status and next action. Flag any project with no log entry in the past 14 days as possibly stalled.
7. Collect every unchecked `- [ ]` item across active projects and the week's notes into **Open loops**. Remove duplicates.
8. Propose 3 priorities for next week and write them under **Plan for next week**. Mark them as proposals for the user to confirm.
9. Commit: `Weekly review YYYY-Www`.
10. Reply with a concise summary: top accomplishments, stalled projects, and the 3 proposed priorities.
