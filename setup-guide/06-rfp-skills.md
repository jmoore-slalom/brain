---
title: "Step 6: RFP and pursuit skills"
date: 2026-12-14
tags: [guide, rfp, skills]
---

# Step 6: RFP and pursuit skills

These skills take a pursuit from an RFP in hand to a submitted package. They sit alongside the core brain skills in `.claude/skills/`. The orchestrator, `brief-to-lovable`, runs the sequence and calls the others in order, so install the orchestrator first and the rest as you receive them.

## Install status

| Skill | Role in the pursuit | Status |
|---|---|---|
| `brief-to-lovable` | Orchestrator. Runs the full post-brief sequence, one step per turn, and decides what comes next | Installed |
| `solution-brief` | Builds the brief that every later artifact is generated from; rebuilt as v2 after team review | To install |
| `evaluator-personas` | Job 1 builds reviewer personas; Job 2 runs a persona pass against a brief, site or deck | To install |
| `slop-audit` | Two editorial passes: an edit, then a check for AI language, before anything goes to the team | To install |
| `price-benchmarking` | Models economics from the shape of the deliverables and benchmarks competitors | To install |
| `review-capture` | Captures team comments, synthesizes the review transcript, catalogues the source folders | To install |
| `lovable-fixes-prompt` | Turns persona-pass findings into a fix prompt for the Lovable site or deck | To install |
| `pursuit-scoring` | Scores the whole pursuit against the RFP | To install |
| `submission-package` | Produces the documents the RFP asked for in the firm template, with owed items listed | To install |
| `orals-working-session` | After downselect: builds the working-session material from the client's agenda email | To install |

The skill names above come from the sequence in `brief-to-lovable`. Update this table as each skill arrives, and correct any name that differs from the skill's actual folder name.

## What the orchestrator does

`brief-to-lovable` follows 12 steps:

1. Research before writing
2. Brief before proposal
3. Personas once
4. Pass, fold, repeat
5. Two editorial passes
6. Price from the deliverables
7. Team review and capture
8. Brief v2
9. Generate the Lovable
10. Pass the Lovable
11. Score and package
12. After downselect

It also holds rules that apply across steps. Proof points carry an owner and date until approved, open calls get a position and owner before generation, the documents the RFP asked for are the submission, and client and pricing data stay inside firm systems. It includes a "prompt pack" of one-line prompts you can hand to a colleague.

## How to install a skill

You will receive each skill as a `.skill` file. To add one:

1. Open a Claude session with your `brain` repo attached with push access (see [Step 2](02-connect-claude.md)).
2. Attach the `.skill` file and say: "Install this skill into my brain repo and add it to the RFP skills table in the setup guide."
3. Claude unpacks the file, reads it, and checks it before installing. A `.skill` file is a zip archive. It contains one folder with a `SKILL.md`, and sometimes scripts or reference files.
4. Claude copies the folder to `.claude/skills/<skill-name>/`, updates the status table above, commits, and pushes.

To do it by hand:

```
unzip my-skill.skill -d /tmp/my-skill
cp -r /tmp/my-skill/<skill-name> .claude/skills/
```

Then edit this table, commit and push.

## Check before you install

- **Read `SKILL.md` first.** A skill is instructions, and some include scripts. Install only skills from sources you trust, and review any scripts before they run.
- **Check the name.** The folder name should match the `name` in the skill's front matter, and the orchestrator calls skills by that name.
- **Check for client content.** Skills built from a real pursuit may name a client or contain internal details. Review them before sharing this repo or turning it into a template (see [Step 1](01-create-repo.md)).
- **Confirm it is listed.** After pushing, start a new session in the repo and ask Claude to list its skills.

## Keeping the data rules

These skills handle client and pricing information. Keep that data in firm-approved systems. This brain repo is private, but confirm your firm's policy before storing client-confidential material in a personal GitHub account. Where policy requires it, use an organization-owned private repo.

## Using the sequence

Start a pursuit with a prompt like:

> Run the pursuit process for this RFP.

Claude uses `brief-to-lovable` to say which step you are on, runs one step per turn, and states the artifact produced, what it changed and what comes next. Ask for "the prompt pack" to get the one-line prompts for each step.
