---
title: Setup guide
date: 2026-12-14
tags: [meta, guide]
---

# Setup guide: your GitHub brain with Claude

This guide walks you through building a personal knowledge base and activity log in GitHub, and using Claude to keep it organized. It replaces an Obsidian-style vault with plain Markdown files that are versioned, backed up, and readable by Claude.

**Time needed:** about 20 minutes. **Cost:** a free GitHub account and access to Claude.

## What you get

- A private repository where all your work, notes, meetings, decisions and projects live
- Daily logs and weekly reviews that Claude helps you write
- Reusable Claude skills (capture, daily note, meeting notes, project setup, inbox filing, weekly review, search)
- A full history of everything you have ever recorded, through Git

## Fastest route

[Fast path: build the whole brain with Claude](00-build-with-claude.md). It lists the exact sequence and prompts used to create this repo, so Claude does most of the work. The numbered steps below are the same process in more detail and also work as a manual route.

## Steps

1. [Create your repository](01-create-repo.md)
2. [Connect GitHub to Claude](02-connect-claude.md)
3. [Make it yours](03-customize.md)
4. [Daily and weekly workflow](04-daily-workflow.md)
5. [Troubleshooting and FAQ](05-troubleshooting.md)
6. [RFP and pursuit skills](06-rfp-skills.md)
7. [Running a pursuit with the skills](07-pursuit-process.md), with the full training microsite in `pursuit-training/`

## How it fits together

```
You  ->  tell Claude what happened ("log today: ...")
Claude  ->  reads CLAUDE.md (the rules) and the matching skill
Claude  ->  writes or updates Markdown notes from templates/
Claude  ->  commits the change
You  ->  push to GitHub (or let Claude push) = backed up and synced
```

The three pieces that make it work:

| Piece | File or folder | Role |
|---|---|---|
| Rules | `CLAUDE.md` | Tells Claude how your brain is organized |
| Skills | `.claude/skills/` | Step-by-step procedures for common jobs |
| Templates | `templates/` | Consistent note formats |

## Sharing this with others

To let teammates or friends build their own copy, see "Make it a template" in [Create your repository](01-create-repo.md). Each person gets their own private repo. Nothing you write is shared.
