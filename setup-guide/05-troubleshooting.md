---
title: "Step 5: Troubleshooting and FAQ"
date: 2026-12-14
tags: [guide]
---

# Step 5: Troubleshooting and FAQ

## Claude does not follow my folder structure

- Confirm `CLAUDE.md` is at the root of the repo, and that Claude has the repo attached or open.
- Ask Claude directly: "Read CLAUDE.md and summarize the rules." If it cannot, it cannot see the repo.

## Claude does not use my skills

- Skills live at `.claude/skills/<name>/SKILL.md`. Check spelling and that each file begins with a `name` and `description` block between `---` lines.
- Skills load automatically in Claude Code. In other Claude interfaces, ask Claude to follow a skill explicitly: "Follow .claude/skills/weekly-review/SKILL.md."
- Make the `description` match how you phrase requests.

## Claude cannot push to GitHub

- Check that the GitHub connection has **write** access to this repo. When adding the repo to a session, ask for push access explicitly.
- If GitHub shows as disconnected or expired, reconnect it at <https://claude.ai/customize/connectors/integration-github>.
- Confirm the Claude GitHub App is installed and that `brain` is in its selected repositories (GitHub **Settings**, **Applications**).
- In a terminal, run `gh auth status` or check your Git credentials. An invalid or expired token is the usual cause.
- Fallback: let Claude commit locally and push yourself with `git push`.

## The GitHub Action "Check notes" fails

It means a note is missing front matter. Every note outside `templates/`, `.claude/` and the root README files must start with a block like:

```
---
title: Something
date: 2026-12-14
tags: [log]
---
```

Add it to the file named in the log. Delete the workflow at `.github/workflows/check-notes.yml` if you do not want the check.

## Merge conflicts when working from two places

Run `git pull` before starting and `git push` after finishing. If a conflict appears, ask Claude: "Help me resolve this merge conflict in the brain repo."

## Can others see my notes?

Not if the repo is **private**. Check under **Settings**, then **General**, then **Danger zone** that visibility is Private.

## Is it safe to put work content here?

Check your employer's policy before storing work or client information in a personal repository. When unsure, keep client names and confidential details out, or use an organization-owned private repo.

## How big can it get?

Plain text is tiny. Avoid committing large files such as videos or big PDFs. Put those elsewhere and link to them.

## Can I move my existing Obsidian notes in?

Yes. Copy the vault's Markdown files into `resources/` or `inbox/` and run "Process my inbox." Wiki-style `[[links]]` keep working in Obsidian.

## How do I undo a mistake?

Everything is in Git history. Ask Claude "Undo the last commit," or run `git revert HEAD`.
