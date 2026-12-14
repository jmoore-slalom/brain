---
title: "Step 7: Running a pursuit with the skills"
date: 2026-12-14
tags: [guide, rfp, process]
---

# Step 7: Running a pursuit with the skills

This page summarizes the spec-driven pursuit process that the RFP skills in [Step 6](06-rfp-skills.md) implement. It is drawn from the firm's training microsite, included in full at [`pursuit-training/Spec-Driven_RFP_Delivery_Training.html`](pursuit-training/Spec-Driven_RFP_Delivery_Training.html). Download it and open it in a browser.

**Handling:** the microsite is a draft (December 2026), is marked proprietary and confidential, and contains internal links. Share it only with people inside the firm, and remove the `pursuit-training/` folder before publishing this guide outside the firm or as a public template.

## The idea

Treat the proposal like a spec-first software build: agree on what the response must say, then generate it and test it.

**Four phases:** Spec, Generate, Test, Ship.

**The one rule:** the brief is locked before anyone drafts. Nothing client-facing is generated from a brief the team has not reviewed.

**The team does not write the content. The team owns the output.** Every generated section has a named reviewer, and nothing ships that its reviewer has not read.

The response takes about four days to build. The remaining time goes to orals practice and team agreement.

## The ten steps and the skill behind each

| # | Step | Phase | Skill |
|---|---|---|---|
| 1 | Kickoff | Spec | `pursuit-response` |
| 2 | One repo: catalogue what the team holds | Spec | `review-capture` (plus `external-research` in parallel) |
| 3 | Solution brief | Spec | `solution-brief`, with `evaluator-personas` |
| 4 | Read and argue: the brief review, then brief v2 | Spec | `review-capture`, `solution-brief` |
| 5 | Generate the response | Generate | `pursuit-response` |
| 6 | Persona passes | Test | `evaluator-personas` |
| 7 | Price | Test | `price-benchmarking` |
| 8 | Score | Test | `pursuit-scoring` |
| 9 | Package | Ship | `pursuit-response` |
| 10 | Orals | Ship | `orals-working-session` |

Three fixed points: research before writing, brief before response, personas before passes. When you run a skill, it goes one step per reply and tells you the artifact it made, what changed and the next step.

## Roles

| Role | During the response |
|---|---|
| **Pursuit Lead** | The orchestrator. Runs the ten steps and the skills, keeps the repo, calendar and open items. Owns strategy, story and win themes, and signs the brief. Does not write or own the proposal |
| **Sales Solution Lead** | Signs the approach in the brief and supplies the staffing plan |
| **Accountable Executive** | Signs off the final proposal, and joins the brief review so sign-off is not the first read |
| **Relationship Lead** | Supplies what the team knows about the evaluators, which the personas are built from. Leads the challenge in the brief review |
| **Capability workstream leads** | One named reviewer per section. They argue the brief, review the generated section and sign it off. They do not draft |
| **Red team reader** | Reads the finished response cold, having seen none of it |
| **Process owner** | Owns the process and the skills, coaches Pursuit Leads, signs the three gates |

Every role adds what it holds to the pursuit's repo. A thin repo produces a generic response.

## Before the kickoff

1. Get Claude and the pursuit skills (this guide covers installing them).
2. Set up the project content hub: a pursuit folder in the firm's Client Management SharePoint site.
3. Download the firm's PowerPoint template from Marketing and attach it in Claude, so masters, fonts and footers match.
4. Prepare the kickoff inputs: the RFP and every addendum, deal strategy, role roster, expectations one-pager, draft calendar, the RFP requirements list and an empty pursuit repo.

## The stages

**Kickoff (day 1).** The four core roles and every capability lead. You leave with a confirmed roster, an accepted calendar, a checked requirements list, a started open-items list, content assignments, and a decision on the response format. It worked when every role has a name, everyone has accepted the calendar, nobody expects to write a section, and everyone knows what they owe the repo.

**Context hub.** Everyone drops content into the pursuit folder in SharePoint. The Pursuit Lead uploads it into the pursuit's Claude project, Claude catalogues and rates each file and flags gaps, and the catalogue goes to the brief review.

**Solution brief.** Run `solution-brief` in the pursuit's Claude project and produce it as a Word document. Upload it to the hub, share it for comments, and bring the comments to the review. The brief has eight sections: the one-line story, their situation in their words, win themes, how value gets measured, commercial guardrails, banned words, proof points, and open calls. Quote the client, take team and timeline only from the staffing plan, give every number proof or a `[TBV]` tag with an owner and date, and draft with gaps marked.

**Read and argue (one hour, recorded).** 15 to 20 minutes of silent reading and commenting, then 40 to 45 minutes arguing premise, scope and price. Afterward `review-capture` produces a comments table, what the transcript added, what is settled and what is owed. Then `solution-brief` runs again to build brief v2, which goes to the process owner for sign-off (Gate 1).

**Generate and fix.** The response is built from the signed brief in the RFP's structure, order, headings and file names, in the firm template. Pending facts are tagged. Fixes go into a new dated file beside the team's copy, never over it, with a change log. Praise freezes: when a reviewer says a section landed, nobody touches it again unless asked.

**Test the draft three ways.** Persona passes ask what is missing. Scoring asks what it costs in points, with a compliance screen first. Price benchmarking asks whether the number will hold. Scores 3 (competition) and 4 (evaluator math) are the ones teams usually skip, which is why they are in the process.

**Deal review.** Once commercials are done, the Pursuit Lead runs it and the Accountable Executive joins. Bring the fee, pricing tool, staffing plan and benchmark grid. Leave with approved commercials and confirmed guardrails.

**Red team and package (Gate 2).** A cold reader plus the Pursuit Lead. Leave with a punch list worked to zero, a re-score, the documents the RFP names, and a short list of what people still owe. Packaging checks: every `[TBV]` and bracket resolved or listed as owed, notes-to-self and pasted RFP text removed, company facts matching across files, every date checked against today, PDF only if the RFP asks.

**Orals.** Practice runs from day 5 to the end of the window: casting, storyboards, dry runs, murder boards, dress rehearsal (Gate 3), polish. One slide per client topic, in their order and words, with its own persona pass.

## Meetings

Nine meetings carry the process: kickoff, Deal Forge (early, larger deals), solution brief review, daily cadence, capability sign-offs, deal review, red team, orals practice and dress rehearsal. A meeting without its inputs gets moved, not held anyway. Two never get cut: the solution brief review before anything is generated, and the red team before anything ships.

## Gates

| Gate | When | Meaning |
|---|---|---|
| 1 Spec + canon | Early, about day 2 | Brief signed, before anything is generated |
| 2 Readiness | About day 4, after the red team | Before anything ships |
| 3 Dress rehearsal | Before orals | The full run, to time |

Gate days are a sample for a 21-day window. Set real dates on the calendar at kickoff.

## Practice prompts for the brief

Run in one chat per pursuit, with the RFP and staffing plan attached.

1. `Build the solution brief for [CLIENT] from the attached RFP, notes and transcripts. One page, the eight sections. Quote their language. Team and timeline come from the staffing plan only. Mark gaps and draft anyway.`
2. `Did we miss anything? Audit the brief against each source: what is in the source and missing from the brief, and whether it belongs.`
3. `Read it as a skeptical [ROLE] who is unhappy with [THEIR CURRENT STATE]. What is missing? Comment-able rows, sentence-sized fixes.`
4. `Fold in [LIST]. Show me exactly what changed.`
5. `List every [TBV] and every open call with its owner and date. Which ones block generation?`

For brief v2: `Run the solution-brief skill again to build version 2 of the [CLIENT] solution brief. Start from brief v1 and fold in the team's comments and the transcript from the solution brief review. Show me what changed and list anything still open.`

Redirects to have ready: `[SECTION] landed. Stop touching it.` / `That is our language. Quote theirs.` / `That is from you, not the plan. Cut it or make it an open call.`

## House rules

- **How we write:** lean, direct, full sentences. No fragment chains or lists of three for rhythm. Honor the brief's banned words. Three coined terms at most per document.
- **How we handle facts:** never invent a figure. Owners are people with names. Client and pricing data stay inside firm systems. Rate cards and client data never go into external tools.
- **How we position:** answer buy-versus-build before the client asks.

## Variants

- **RFI.** One row per question in a tracker, each with an owner. No SOW and no fee.
- **Proactive proposal.** No RFP to mirror. The brief shrinks to story, scope and commercial shape, and argues against buying a product or doing nothing.
- **Short fuse.** Brief review on day one. Price settled in the daily. The red team still happens.

## Known gaps between the training and the skills

The training is a draft, and some of it differs from the installed skills. Resolve these before you rely on either.

| Topic | Training says | Installed skill says |
|---|---|---|
| Response format | Choose microsite or deck at kickoff. Most responses today are microsites | `pursuit-response` builds a Word document in the firm template and says there is no site |
| Microsite edit loop | Not yet defined | Not covered |
| Number of win themes | Five at most | `solution-brief`: three at most. Four means the brief hasn't decided |
| Theme redirect | "Six themes. Decide." | "Four themes. Decide." |
| Brief length | One page in principle, often several pages in practice | One page, brutally short |

Open items the training itself marks as still to confirm: what Deal Forge is and who runs it, gate pass criteria and the meaning of "canon," the weekday status digest, the red team recruiting process, the deal review template, and orals session templates.

## Where pursuit files live

The training keeps pursuit content in the firm's Client Management SharePoint site and in the pursuit's Claude project, and says client and pricing data stay inside firm systems. Follow that. Keep the skills, templates and this guide in your GitHub brain, and keep client-confidential pursuit files in the approved location.
