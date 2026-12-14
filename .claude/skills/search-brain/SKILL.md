---
name: search-brain
description: Find and synthesize what the brain already contains about a topic, person, project or time period. Use when the user asks "what do I know about", "when did I", "find my notes on", "what did I decide about", or "summarize my work on".
---

# Search the brain

1. Search with `grep -ril "<term>" --include="*.md" .` and also try synonyms, plural forms and person or project names. Check front matter tags and filenames too (`find . -iname "*term*"`).
2. Read the most relevant notes. Prefer recent notes, `decisions/` and project READMEs for authoritative answers; use daily notes for the timeline.
3. Answer the question directly, then list the source notes as relative links with their dates. For "when did I" questions, give the date and link to the note.
4. If notes conflict, show both and the dates; do not silently pick one.
5. If nothing is found, say so plainly and list the terms searched. Do not fill gaps from general knowledge as if it were the user's own notes.
6. Offer to save a synthesis as a new note in `resources/` when the answer is substantial. Do not create it without being asked.

Searching never modifies the repo.
