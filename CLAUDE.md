# Instructions for Claude: working in this brain

This repository is the owner's second brain and activity log. Your job is to keep it organized, accurate and useful. Read `README.md` for the folder layout.

## Core rules

1. **Never delete notes.** Move stale material to `archive/`.
2. **Preserve the owner's words.** When capturing, keep original wording; add structure around it rather than rewriting it.
3. **Always use the templates** in `templates/` for new notes of that type.
4. **Front matter on every note**: `title`, `date` (YYYY-MM-DD), `tags` (list). Projects also get `status` (`active`, `on-hold`, `done`) and `due` if known.
5. **Link generously.** When a note mentions a known person, project or decision, link to it with a relative path. Create a stub note if the person or project does not exist yet and is likely to recur.
6. **Dates are absolute.** Write `2026-03-04`, never "yesterday" or "next Friday".
7. **Do not invent facts.** If something is unclear (a date, an owner, a name), leave a `TODO:` marker instead of guessing.
8. **No secrets.** Never write passwords, tokens or keys into notes. Warn the owner if they paste one.

## Where things go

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

After changing notes, commit with a short imperative message, for example `Log 2026-03-04 and add Acme kickoff meeting`. Group one logical session into one commit. Do not push unless asked, or unless the owner has said pushes are routine.

## Style

Plain, concise Markdown. Bullets for logs, short prose for explanations. No emojis unless the owner uses them.

## Owner profile (edit me)

- Name: TODO
- Role / work: TODO
- Current focus areas: TODO
- Preferred tags: see `resources/tag-vocabulary.md`
