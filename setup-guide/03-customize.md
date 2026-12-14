---
title: "Step 3: Make it yours"
date: 2026-12-14
tags: [guide]
---

# Step 3: Make it yours

## 1. Fill in your profile

Open `CLAUDE.md` and edit **Owner profile**: your name, role, current focus areas. This helps Claude link and tag notes sensibly.

## 2. Set your tag vocabulary

Edit `resources/tag-vocabulary.md`. Add 5 to 10 topics you actually work on (for example `client-acme`, `finance`, `writing`). A short, stable list beats a sprawling one.

## 3. Create your first areas and projects

- **Areas** are ongoing responsibilities. Create `areas/<name>.md`, one per area (for example `areas/health.md`, `areas/my-team.md`).
- **Projects** have an outcome and an end. Tell Claude: "Set up a new project called Website Redesign. Done means the new site is live by 2027-02-01."

## 4. Adjust the rules

`CLAUDE.md` is plain English. Change it freely:

- Different folder names? Update the "Where things go" section and `README.md`.
- Want Claude to push automatically? Change the Commits section.
- Want a different tone or format? Add a line to Style.

## 5. Tweak or add skills

Each skill is a folder in `.claude/skills/<name>/` containing a `SKILL.md`:

```
---
name: my-skill
description: One sentence on what it does and when to use it.
---

# Steps
1. ...
```

The `description` is what tells Claude when to use the skill, so make it specific, with the phrases you would naturally say. Good candidates for your own skills: a client status report, a monthly expense log, a reading list, a journaling prompt.

To change an existing skill, edit its `SKILL.md`. Keep skills short and procedural.

## 6. Optional: Obsidian

Open the repo folder as an Obsidian vault if you want graph view and backlinks. The `.obsidian/` folder is already git-ignored.

## 7. Optional: Quick daily note without Claude

```
scripts/new-daily.sh
```

Creates today's note from the template.
