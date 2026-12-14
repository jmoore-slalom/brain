---
name: meeting-notes
description: Turn rough notes, a transcript or a verbal recap of a meeting into a structured meeting note with decisions and action items. Use when the user says "meeting notes", "I just met with", "call with", or pastes a transcript.
---

# Meeting notes

1. Gather: title, date (default today), attendees, project if any. Infer from the input; leave `TODO:` where unknown rather than guessing.
2. Create `meetings/YYYY/YYYY-MM-DD-short-title.md` from `templates/meeting.md`.
3. Fill **Summary** (3-5 bullets), **Discussion notes** (grouped by topic), **Decisions**, and **Action items** as `- [ ] Owner - action - due YYYY-MM-DD`. Convert relative dates to absolute dates.
4. For each significant decision, also offer to create a record in `decisions/` (create it if the user agrees or if the decision is clearly major).
5. Link attendees to `people/` notes; create a stub from `templates/person.md` for recurring attendees without one, and add an interaction-log line.
6. Add a one-line entry linking to the meeting in the day's daily note (create the daily note via the `daily-note` skill if needed).
7. Commit: `Meeting: <title> (YYYY-MM-DD)`.
8. Reply with the action items list and the file path.
