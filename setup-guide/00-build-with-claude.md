---
title: "Fast path: build the whole brain with Claude"
date: 2026-12-14
tags: [guide]
---

# Fast path: build the whole brain with Claude

This is the exact sequence used to create this repository. Follow it in order and Claude does most of the work. You only do the steps that need your own GitHub login.

## Sequence at a glance

| # | Who | Action |
|---|---|---|
| 1 | You | Create an empty **private** GitHub repo named `brain` |
| 2 | You | Connect GitHub to Claude (one time) |
| 3 | You | Ask Claude to build the structure |
| 4 | Claude | Builds folders, rules, templates, skills and the setup guide |
| 5 | You | Ask Claude to attach the repo with push access |
| 6 | Claude | Pushes everything to GitHub |
| 7 | You | Fill in your profile and start logging |

## 1. Create the empty repository (you)

On github.com, click **New repository**.

- Name: `brain`
- Visibility: **Private**
- Do **not** add a README, .gitignore or license. An empty repo keeps the first push simple.

## 2. Connect GitHub to Claude (you)

Follow [Step 2: Connect GitHub to Claude](02-connect-claude.md), part A. In short: open <https://claude.ai/customize/connectors/integration-github>, connect, install the Claude GitHub App, and select your `brain` repo.

Check that it worked: the connector page shows GitHub as connected. If you started a conversation before connecting, **start a new conversation**, because an open chat may not notice the new connection.

## 3. Ask Claude to build the structure (you)

Paste a prompt like this into a Claude conversation:

> I want to use GitHub as my second brain, the way I used Obsidian, to store all of my work and activities. Set up a repository with folders for inbox, daily notes, projects, areas, resources, people, meetings, decisions and archive. Include templates, a CLAUDE.md with rules for how you should file things, and skills for capture, daily notes, meeting notes, project setup, inbox filing, weekly review and search. Also add a setup-guide folder so other people can build the same environment in Claude.

Adapt the wording to your own work. If you do not use some folders (for example, `people`), say so.

## 4. What Claude builds

Claude creates and commits:

- **Folders** for each kind of note, kept in Git with `.gitkeep` files
- **`README.md`**: the map of the repo and its conventions
- **`CLAUDE.md`**: the rules Claude follows every time (where things go, front matter, absolute dates, no deletions, no secrets, commit style)
- **`templates/`**: daily, meeting, project, person, decision, weekly review and inbox note
- **`.claude/skills/`**: one folder per skill, each with a `SKILL.md`
- **`scripts/new-daily.sh`**: creates today's note without Claude
- **`.github/workflows/check-notes.yml`**: checks that notes have front matter
- **`.gitignore` and `.gitattributes`**: keeps secrets and local settings out of Git
- **`setup-guide/`**: the guide you are reading
- A first daily note and a first commit

If GitHub is **not** connected yet, Claude builds all of this in its own workspace and gives you a zip. You can unzip it and push it yourself (see [Step 1, Option B](01-create-repo.md)). That is a fine fallback.

## 5. Attach the repo with push access (you)

Tell Claude:

> Add my GitHub repo `<your-username>/brain` to this session with push access.

Replace `<your-username>` with your GitHub name. Push access is needed so Claude can save your notes. Read-only access is enough if you only want Claude to search.

If Claude says access is denied, see [Step 2, part C](02-connect-claude.md) and [Troubleshooting](05-troubleshooting.md).

## 6. Claude pushes it (Claude)

Claude connects the local files to your repo and pushes the `main` branch. If your repo is empty (as recommended in step 1), this works without merging anything. If the repo already has a README, Claude pulls it in first and merges before pushing.

Check in GitHub: you should see all folders, `CLAUDE.md`, `README.md` and a commit history.

## 7. Make it yours (you)

Open `CLAUDE.md` and fill in the **Owner profile**. Then follow [Step 3: Make it yours](03-customize.md) and [Step 4: Daily and weekly workflow](04-daily-workflow.md).

## 8. Install your team's skills (you)

Attach each `.skill` file in a Claude session that has the repo attached with push access and say: "Install this skill into my brain repo and add it to the setup guide." For the RFP and pursuit set, see [Step 6: RFP and pursuit skills](06-rfp-skills.md), which lists every skill, its status, which one is the current orchestrator and what each needs to run. Then read [Step 7: Running a pursuit with the skills](07-pursuit-process.md) for the process and the full training microsite.

## Why this order

- An empty private repo avoids merge conflicts on the first push.
- Connecting GitHub before the session lets Claude push directly.
- Asking for push access explicitly gives Claude only what it needs.
- Building the setup guide as part of the repo means anyone you share the template with gets the instructions with it.

## Lessons from the first run

- A repo that Claude cannot see usually means GitHub was connected after the chat started, or the repo was not selected in the GitHub App. Start a new chat and check the app's repository list.
- An invalid or expired GitHub token blocks pushes. Reconnect at the connector page.
- Do not clone over an existing local folder with the same name. Claude checks first and pushes the existing folder instead.
- Skills and templates are plain text. You can edit any of them later without touching code.
