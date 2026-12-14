---
name: "review-capture"
description: "Capture every comment on a team-reviewed brief, synthesize them with the review transcript, and catalogue the team's source material before the next version. Use when asked to \"capture all comments,\" \"analyze the brief alongside the transcript,\" or \"catalogue these documents.\""
---

# review-capture — what the team said, what is settled, what is owed

The step between a reviewed brief and the next version. Three jobs, run in whatever order the inputs arrive; the output of all three is what the next brief is built from.

## Job 1 — Comments captured

Input: the team-commented `.docx`. Extract from the document XML, not from a rendered view: comments, replies, and tracked or untracked edits to the body.

Output, one table: number, author, anchor (the sentence commented on, quoted), the comment, what it changes (premise, scope, price, proof, wording), owner for the change, and status (accept, discuss, decline with reason). Then a short list of conflicts (two reviewers wanting opposite things) and the order of work for the next version.

Rules: every comment appears, including the one-word ones. Untracked edits are listed as comments by the editor. Nothing is resolved in this table; it records.

## Job 2 — Transcript synthesis

Input: the review-meeting transcript plus the comments table. The discussion always moves further than the comments; read for what changed after someone pushed back.

Output in four parts:
- **What the transcript added beyond the comments.** Decisions, new facts, and reversals, each with who said it.
- **Settled.** Positions the room agreed on, stated as the next brief will state them.
- **Owed.** Every open item with owner and date: price, permissions to name clients, named client leads, platform confirmations, Q&A answers. An item with no owner is assigned to the pursuit lead and flagged.
- **What the next version says differently.** The sentences that change, from and to. If the premise changed ("do not assume the existing integration works"), say so first; it reorders everything else.

Close with the two or three decisions the user must make before anyone generates the next version.

## Job 3 — Source catalogue

Input: the folders the team connected (decks, prior proposals, templates, URLs). Work on the user's machine where possible; do not move large files.

For each file: name, type, one-line content summary, rating (A: use directly; B: adapt; C: context only), and the brief section it feeds. Extract slide and document text once and save it beside the sources in an `_source_extracts` folder so later passes read text, not decks. Note deliverable exemplars and pricing comparables found in unrelated pursuits; they are usually the most useful finds. Note the brand template if one is present (colors, fonts, logo) for later packaging.

## Working style

- Quote anchors exactly; reviewers recognize their own sentence and trust the capture.
- Record disagreement as disagreement. Do not pick a winner in the capture; do pick one in the synthesis, with the reason.
- Owners are people with names, not teams.
- Client and pricing data stay inside Slalom systems.
