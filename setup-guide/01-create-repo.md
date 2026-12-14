---
title: "Step 1: Create your repository"
date: 2026-12-14
tags: [guide]
---

# Step 1: Create your repository

## Option A: Use the template (easiest)

If someone shared a template repository with you:

1. Open the template repo on GitHub.
2. Click **Use this template**, then **Create a new repository**.
3. Name it `brain` (or anything you like).
4. Set visibility to **Private**. This matters: your notes are personal.
5. Click **Create repository**.

## Option B: Start from a zip

1. On github.com, click **New repository**. Name it `brain`, choose **Private**, and do **not** add a README or .gitignore.
2. Unzip the starter folder on your computer.
3. In a terminal, from inside the unzipped `brain` folder:
   ```
   git remote add origin https://github.com/<your-username>/brain.git
   git push -u origin main
   ```
   If the folder is not yet a Git repo, run `git init -b main`, `git add -A` and `git commit -m "Initial commit"` first.

## Clean out the example content

The starter includes one sample daily note under `daily/`. Delete it if it is not yours. Keep everything else.

## Make it a template (for the person sharing)

If you are the one distributing this setup, keep your real brain private and publish a separate clean copy. Build the copy with the export script, which you can re-run every time you change a skill:

```
scripts/export-shared.sh ~/brain-shared
```

The script:

- copies `.claude/skills/`, `setup-guide/`, `templates/`, the GitHub check, `README.md`, `CLAUDE.md`, the tag vocabulary, `scripts/new-daily.sh` and `scripts/package-skills.sh`
- builds fresh upload-ready zips of every shared skill in `dist/skills/`
- leaves out your daily notes, meetings, people, projects, areas, decisions, inbox and archive, and recreates those folders empty
- resets the "Owner profile" in `CLAUDE.md` to `TODO`
- starts a new Git repository with one commit and no history of yours

Add `--include-archive` if you also want the archived skills shared.

To guard against leaking a name, list words in `scripts/export-denylist.txt`, one per line. If any appear in the export, the script stops and shows every match.

To publish or update the shared copy:

1. First time only: create an empty repo in the right GitHub organization, then in the export folder run `git remote add origin <url>` and `git push -u origin main`. In **Settings**, tick **Template repository**.
2. To update later: re-run the script into a new folder, copy its contents over the shared repo's working copy (or replace the repo's files), review `git diff`, commit and push.
3. Colleagues use **Use this template** to get their own independent private copy. Changes you push later do not reach copies they already made, so tell them when skills change and how to pull the new versions (copy the updated `.claude/skills/` folders).

A template repo must be visible to the people you share it with. The export script lives only in your own brain; it is not copied into the shared repo.

## Checkpoint

You should see folders named `inbox`, `daily`, `projects`, `areas`, `resources`, `people`, `meetings`, `decisions`, `archive`, `templates`, plus `CLAUDE.md` and `README.md`.
