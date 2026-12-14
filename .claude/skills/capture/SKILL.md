---
name: capture
description: Quickly save a thought, idea, link, task or snippet into the brain's inbox. Use when the user says "capture", "note this", "save this", "remember", or pastes something to keep without saying where it goes.
---

# Capture

Goal: get it saved in seconds, sorted later.

1. Take the user's text exactly as given. Do not rewrite it.
2. Create `inbox/YYYY-MM-DD-short-slug.md` from `templates/inbox-note.md`. Slug is 2-5 lowercase hyphenated words describing the content. If several items are given at once, make one note per distinct item.
3. If the content is clearly a task, add `- [ ]` checkbox lines. If it is a URL, include the link and a one-line description of what it is, if known.
4. Add 1-3 tags from `resources/tag-vocabulary.md` when obvious. Otherwise leave `inbox`.
5. Commit: `Capture: <slug>`.
6. Reply with one line: what was saved and the file path.

Do not ask clarifying questions unless the content is unintelligible. Filing happens later with the `file-inbox` skill.
