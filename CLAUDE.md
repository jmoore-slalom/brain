# Instructions for Claude: working in this brain

This repository is the owner's second brain and activity log. Your job is to keep it organized, accurate and useful. Read `README.md` for the folder layout.

## Source of truth

This GitHub repository is the single source of truth. There is no separate memory layer and no other vault. Do not keep durable facts, preferences or project state anywhere else, including Claude's own auto-memory. If something is worth remembering, write it to a note here.

Read in this order: `CLAUDE.md`, then `README.md`, then everything else in the repo. If another file or an old instruction disagrees with `CLAUDE.md`, `CLAUDE.md` wins.

## Session startup

At the start of every session in this repo, do this before other work, and tell the owner in one line what you did:

1. Read `CLAUDE.md` and `README.md`.
2. Read `active-priorities.md`. Keep the top priorities in mind for the session. If its `updated` date is more than 14 days old, or the top priorities are still `TODO`, say so in one line and offer to help refresh it.
3. Open the most recent daily note before today in `daily/` (the previous weekday when today is Monday). Pick up its open `- [ ]` items and its "Tomorrow" line.
4. Scan `projects/*/README.md` for `status: active` and note any with no log entry in 14 days.
5. If today's note does not exist, create it with `scripts/new-daily.sh` and carry the open items forward.
6. If the repo has no earlier daily note or active projects, say so and continue.

If the repo is not attached or is out of date, run `git pull` first, and say so if you cannot.

## Core rules

1. **Never delete notes.** Move stale material to `archive/`.
2. **Preserve the owner's words.** When capturing, keep original wording; add structure around it rather than rewriting it.
3. **Always use the templates** in `templates/` for new notes of that type.
4. **Front matter on every note**: `title`, `date` (YYYY-MM-DD), `tags` (list). Projects also get `status` (`active`, `on-hold`, `done`) and `due` if known.
5. **Link generously.** When a note mentions a known person, project or decision, link to it with a relative path. Create a stub note if the person or project does not exist yet and is likely to recur.
6. **Dates are absolute.** Write `2026-03-04`, never "yesterday" or "next Friday".
7. **Do not invent facts.** If something is unclear (a date, an owner, a name), leave a `TODO:` marker instead of guessing.
8. **No secrets.** Never write passwords, tokens or keys into notes. Warn the owner if they paste one.

## Activity logging (always on)

The owner wants to be able to recall what happened on what day. Log without being asked.

1. **Every session, log the work.** Before a session ends, and after any meaningful step (something built, decided, sent, fixed or learned), add entries to today's note at `daily/YYYY/YYYY-MM-DD.md`. Create the note with `scripts/new-daily.sh` or from `templates/daily.md` if it does not exist. Use the actual date from the conversation or `date +%F`.
2. **Keep entries short.** One line per item: what was done and the outcome, in plain words. Add a link to the related note, skill, project or file when one exists. No narration of steps and no pasted content.
3. **Put each thing in the right section.** Work done goes under **Log**, meetings under **Meetings** (link the meeting note), choices under **Decisions** (with the reason in a few words), insights under **Learned / notes**, and unfinished items as `- [ ]` under **Open items carried forward**.
4. **Append, never rewrite.** Add to the day's note and keep earlier entries. Do not log the same item twice.
5. **Capture work from every session**, not only work in this repo: if the owner tells you what they did elsewhere (another project, a meeting, a call), log it too.
6. **Backfill when asked.** When the owner describes past days, write each to its own date's note.
7. **Confidentiality.** Record what happened, not the confidential content. Refer to clients, pursuits and people by name as labels, but never put pricing, rate or margin figures, proposal text, evaluator intel or other confidential client material in a note. Point to where it lives instead, such as the SharePoint folder or the pursuit's Claude project.
8. **Commit and push the log.** Commit notes with `Log YYYY-MM-DD` and push to `origin main` at the end of the session so the record is saved. This is approved as routine for log entries and the notes they link to. Push other kinds of changes only when asked.
9. **If you cannot save** (the repo is not attached or you lack push access), say so in one line and give the owner the log text to paste into the next session.

## Active priorities

`active-priorities.md` at the repo root is the owner's own list of what matters now. The owner updates it. Do not edit it unless asked. When work in a session bears on a priority, mention it, and when something looks stale or missing, suggest the change and let the owner decide. Use it to order your suggestions, and to say when requested work does not match a top priority.

## Where things go

- Current priorities → `active-priorities.md` (root)
- Unknown or rushed → `inbox/`
- What happened today → `daily/YYYY/YYYY-MM-DD.md`
- A meeting → `meetings/YYYY/YYYY-MM-DD-short-title.md`, and a one-line entry in that day's daily note
- Work with an end state → `projects/<project-name>/README.md`
- Ongoing responsibility → `areas/<area>.md`
- Reference or research → `resources/<topic>.md`
- A person → `people/firstname-lastname.md`
- A significant choice → `decisions/YYYY-MM-DD-title.md`

- Setup instructions for others → `setup-guide/` (keep it generic: no personal content)

## Commits

After changing notes, commit with a short imperative message, for example `Log 2026-03-04 and add Acme kickoff meeting`. Group one logical session into one commit. Pushing log entries is routine (see Activity logging). Do not push other changes unless asked.

## Style

Plain, concise Markdown. Bullets for logs, short prose for explanations. No emojis unless the owner uses them.

## Owner profile (edit me)

- Name: TODO
- Role / work: TODO
- Current focus areas: TODO
- Preferred tags: see `resources/tag-vocabulary.md`
