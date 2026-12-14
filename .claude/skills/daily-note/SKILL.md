---
name: daily-note
description: Create or update today's daily note and log activity. Use when the user says "log today", "daily note", "what I did today", "add to today", or reports work they completed, decisions made, or things learned.
---

# Daily note

1. Determine today's date (use the date in the conversation context; if unsure, run `date +%F`). Path: `daily/YYYY/YYYY-MM-DD.md`.
2. If the file does not exist, create it from `templates/daily.md`, filling `{{date}}` and `{{weekday}}`. Pull unchecked `- [ ]` items from the most recent previous daily note into "Open items carried forward".
3. Place what the user reported into the right sections: work done under **Log**, meetings under **Meetings** (link to the meeting note if one exists), choices under **Decisions**, insights under **Learned / notes**. Keep the user's wording.
4. Append to existing sections rather than overwriting. Never remove prior content.
5. If a log entry concerns a known project, link it: `[Project](../../projects/<name>/README.md)`. Also add a dated one-line entry to that project's **Log**.
6. If a person is mentioned who has a note in `people/`, link them and add an entry to their interaction log.
7. Commit: `Log YYYY-MM-DD`.
8. Reply with a two-line summary of what was recorded.
