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

If you are the one distributing this setup:

1. Remove personal content: your daily notes, meetings, people, projects, and the "Owner profile" values in `CLAUDE.md`.
2. In the repo on GitHub, go to **Settings**, then tick **Template repository**.
3. Share the repo link. Others use **Use this template** to get their own independent private copy.

A template repo must be visible to the people you share it with. Keep your real brain in a separate private repo.

## Checkpoint

You should see folders named `inbox`, `daily`, `projects`, `areas`, `resources`, `people`, `meetings`, `decisions`, `archive`, `templates`, plus `CLAUDE.md` and `README.md`.
