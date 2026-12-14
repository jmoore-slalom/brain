---
title: "Step 6: RFP and pursuit skills"
date: 2026-12-14
tags: [guide, rfp, skills]
---

# Step 6: RFP and pursuit skills

These skills take a pursuit from an RFP in hand to a submitted response and into orals. They sit alongside the core brain skills in `.claude/skills/`. One skill, `pursuit-response`, runs the whole sequence and calls the others in order, so install all of them together.

## Install status

| Skill | Role in the pursuit | Status |
|---|---|---|
| `pursuit-response` | **Master orchestrator.** Works out where the pursuit stands, runs each step the inputs allow, generates the Word response from the brief, fixes it and packages the documents the RFP names | Installed |
| `external-research` | Public-source research on the client, evaluators, competitors, buy-versus-build, regulation and our own footprint, delivered as a Research Briefing with a rated fact ledger | Installed |
| `review-capture` | Captures every comment on a reviewed brief, synthesizes them with the review transcript, and catalogues the team's source material | Installed |
| `solution-brief` | Builds the one-page brief that every later artifact is generated from | Installed |
| `evaluator-personas` | Job 1 builds the evaluator personas; Job 2 runs a persona pass against any draft (includes `references/prompts.md`) | Installed |
| `price-benchmarking` | Benchmarks the fee against modeled competitor bids and turns it into a pricing position | Installed |
| `pursuit-scoring` | Compliance screen, then scores against the client's questions, matrix, competition and evaluator arithmetic (includes `references/prompts.md`) | Installed |
| `orals-working-session` | After downselect: builds working-session slides to the client's agenda and runs a persona pass on an orals deck | Installed |
| `brief-to-lovable` | Older orchestrator for the Lovable-site route | **Archived** at `archive/skills/brief-to-lovable/` (superseded by `pursuit-response`) |
| `submission-package` | Older packaging skill that builds a PDF from a brief and a Lovable site | **Archived** at `archive/skills/submission-package/` (superseded by `pursuit-response`) |
| `slop-audit` | Editorial passes: an edit, then a check for AI language. Only the older Lovable route calls it | Not installed (not needed for the current route) |
| `lovable-fixes-prompt` | Turns persona-pass findings into a fix prompt for a Lovable site or deck. Only the older Lovable route calls it | Not installed (not needed for the current route) |

Add each new skill to this table as it arrives.

## Which skill is the current path

`pursuit-response` states that it replaces `brief-to-lovable` and `submission-package`. It builds the response as a Word document in the firm template, with no separate site and no second tool. The two older skills describe the earlier route: a Lovable site plus a PDF package.

The two older skills were part of the original set, and their descriptions overlap with `pursuit-response` (both trigger on "run the pursuit process"), so Claude could pick the wrong one. This setup uses the Word-response route, so both were moved with `git mv` from `.claude/skills/` to `archive/skills/`. Claude no longer loads them, and their history is kept.

If you set this up yourself, do the same once you install the full set:

```
mkdir -p archive/skills
git mv .claude/skills/brief-to-lovable archive/skills/
git mv .claude/skills/submission-package archive/skills/
```

To use the Lovable route instead, move them back, install `slop-audit` and `lovable-fixes-prompt`, and archive `pursuit-response` so it does not compete. `slop-audit` and `lovable-fixes-prompt` are only called by the older route, so the Word-response route does not need them.

## How the skills fit together

```
pursuit-response   (orchestrator)
 |
 |-- 1 Kickoff          requirements list, roster, calendar
 |-- 2 Repo + research  review-capture (catalogue) + external-research
 |-- 3 Brief            solution-brief + evaluator-personas (Job 1)
 |-- 4 Read and argue   review-capture (comments + transcript), then brief v2
 |-- 5 Generate         Word response in the firm template
 |-- 6 Persona passes   evaluator-personas (Job 2)
 |-- 7 Price            price-benchmarking
 |-- 8 Score            pursuit-scoring, then red team
 |-- 9 Package          the documents the RFP names
 `-- 10 Orals           orals-working-session
```

Each skill also works on its own. Say "benchmark our pricing" or "run a persona pass on this draft" and the matching skill runs without the orchestrator.

## Prerequisites

- **Web search.** `external-research` needs it and stops if it cannot search. Run it in a session that has web search turned on.
- **Word document skill.** `pursuit-response` and `price-benchmarking` build `.docx` files with Claude's built-in docx skill. It is not stored in this repo. Confirm it is available in your session.
- **Firm template and brand assets.** The skills name the firm's colors and fonts. If a `.potx` template is in a connected folder, they use it.
- **A pursuit project.** Keep each pursuit's files together, for example under `projects/<client>-rfp/` in this repo or in a firm-approved location. See the data rules below.
- **Optional.** The deep-research skill, which `external-research` uses when installed.

## How to install a skill

You will receive each skill as a `.skill` file. To add one:

1. Open a Claude session with your `brain` repo attached with push access (see [Step 2](02-connect-claude.md)).
2. Attach the `.skill` file and say: "Install this skill into my brain repo and add it to the RFP skills table in the setup guide."
3. Claude unpacks the file and reads it before installing. A `.skill` file is a zip archive. It contains one folder with a `SKILL.md`, and sometimes a `references/` folder.
4. Claude copies the folder to `.claude/skills/<skill-name>/`, checks that the files match the original, updates the table above, commits, and pushes.

To do it by hand:

```
unzip my-skill.skill -d /tmp/my-skill
cp -r /tmp/my-skill/<skill-name> .claude/skills/
```

Then edit this table, commit and push.

You may find a zero-byte `<skill-name>.skill` file inside an archive. It is an empty leftover from packaging. Skip it.

## Check before you install

- **Read `SKILL.md` first.** A skill is instructions, and some include scripts. Install only skills from sources you trust, and review any scripts before they run. The skills in this set are plain instructions with no scripts.
- **Check the name.** The folder name should match the `name` in the skill's front matter, and the orchestrator calls skills by that name.
- **Check for overlap.** Two skills with similar trigger phrases compete. When a new skill says it replaces another, decide which one stays.
- **Check for client content.** Skills built from real pursuits can name clients or carry firm-internal details. Review them before sharing this repo or turning it into a template (see [Step 1](01-create-repo.md)).
- **Confirm it is listed.** After pushing, start a new session in the repo and ask Claude to list its skills.

## Data rules

These skills handle client and pricing information. Every one of them says to keep client and pricing data inside firm systems and out of external tools and search queries. This brain repo is private, but confirm your firm's policy before storing client-confidential material in a personal GitHub account. Where policy requires it, use an organization-owned private repo or keep pursuit files in the firm's approved location and store only the skills here.

## Learn the process

[Step 7: Running a pursuit with the skills](07-pursuit-process.md) explains the ten steps, roles, meetings and gates behind these skills. The firm's full training microsite is in `pursuit-training/`. Read it before your first pursuit.

## Using the sequence

Start a pursuit with a prompt like:

> Use pursuit-response to run the pursuit for this RFP. The RFP is attached.

Claude opens with one status line (what exists, what comes next, days remaining), runs every step the inputs allow, and pauses where people have to act: the team's brief review, the deal review, the red team and orals practice. After each step it states the artifact, what changed and the next step.

Each skill also carries a prompt sequence you can run by hand. Ask "give me the prompts" for `solution-brief`, `external-research`, `evaluator-personas`, `pursuit-scoring` or `price-benchmarking`.
