# Brain

A personal knowledge base and work log, kept as plain Markdown in Git. It replaces an Obsidian vault: everything is text, versioned, searchable, and readable by Claude.

## Structure

| Folder | Purpose |
|---|---|
| `inbox/` | Quick capture. Unsorted notes, links, ideas. Emptied during weekly review. |
| `daily/` | One note per day, `daily/YYYY/YYYY-MM-DD.md`. What you did, decided, learned. |
| `projects/` | Things with an outcome and an end. One folder per project, each with a `README.md`. |
| `areas/` | Ongoing responsibilities with no end date (health, finances, a job role, a team). |
| `resources/` | Reference material by topic: how-tos, research, bookmarks, snippets. |
| `people/` | One note per person: context, last contact, things to remember. |
| `meetings/` | `meetings/YYYY/YYYY-MM-DD-title.md`. Notes, decisions, action items. |
| `decisions/` | Decision records: what was decided, why, alternatives considered. |
| `archive/` | Finished projects and stale notes. Move here, never delete. |
| `templates/` | Note templates used by the skills. |
| `setup-guide/` | Step-by-step guide for setting up this environment in Claude. Share it with others. |
| `scripts/` | Small helper scripts. |
| `.claude/skills/` | Skills Claude uses to maintain this brain (see below). |

The note `active-priorities.md` at the repo root holds the owner's current priorities. The owner updates it, and Claude reads it at the start of each session.

## Conventions

- Filenames: lowercase, hyphens, no spaces. Dated notes start with `YYYY-MM-DD`.
- Every note starts with YAML front matter (`title`, `date`, `tags`, plus `status` for projects).
- Link notes with relative Markdown links, for example `[Acme](../projects/acme/README.md)`. Wiki-style `[[links]]` also work if you open the repo in Obsidian.
- Tags go in front matter as a list. Keep a small, stable vocabulary (see `resources/tag-vocabulary.md`).
- Commit often. One commit per capture session is fine. Git history is your timeline.

## Skills

Skills live in `.claude/skills/` and are picked up automatically when Claude Code runs in this repo.

| Skill | Use it to |
|---|---|
| `capture` | Drop a thought, link, or task into the inbox fast |
| `daily-note` | Create or update today's note, log activity |
| `meeting-notes` | Turn rough notes or a transcript into a structured meeting note |
| `project-setup` | Start a new project with the standard layout |
| `file-inbox` | Sort inbox items into the right folders |
| `weekly-review` | Review the week, roll up open items, plan the next |
| `search-brain` | Find and synthesize what you already know on a topic |

### RFP and pursuit skills

`pursuit-response` runs a pursuit from RFP to submitted Word response and into orals, calling `external-research`, `review-capture`, `solution-brief`, `evaluator-personas`, `price-benchmarking`, `pursuit-scoring` and `orals-working-session`. `brief-to-lovable` and `submission-package` are the older Lovable route; they are superseded by `pursuit-response` and archived in `archive/skills/`. See `setup-guide/06-rfp-skills.md` for the full list, install status and prerequisites.

## Using it with Claude

Open this repo in Claude Code (or any Claude session with the repo attached) and say things like "log today: finished the proposal, call with Dana moved to Thursday" or "run my weekly review". `CLAUDE.md` tells Claude how this brain is organized.

## Using it with Obsidian (optional)

Open the repo folder as a vault. Everything works as is. `.obsidian/` is git-ignored so your local settings do not clutter history.

## Privacy

Keep this repository **private**. Do not store passwords, API keys, or client-confidential material that you are not permitted to keep in a personal repo.
