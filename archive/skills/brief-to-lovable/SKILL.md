---
name: "brief-to-lovable"
description: "Run the full post-brief pursuit sequence end to end, calling the pursuit skills in order: research briefing, brief, personas, passes, edits, review capture, catalogue, brief v2, Lovable, fixes, score, package. Use when asked to \"run the pursuit process,\" \"take this RFP through the whole thing,\" or \"what's next\" on a pursuit."
---

# brief-to-lovable — the pursuit sequence, as an orchestrator

The repeatable sequence from an RFP in hand to a submitted package, as run on Capital One (Sept 2026). Each step names the skill that does the work and the artifact it produces; this skill decides what comes next and refuses to skip steps that have cost us before. Run one step per turn unless the user asks for several; after each, state the artifact, what it changed, and the next step.

## The sequence

1. **Research before writing.** Deconstruct the RFP line by line (required documents, page limits, questions, pillars, dates). Fan out external research on the client, the vendors, the regulation and the competitors in parallel; flag every fact by source quality. Compare against any drafts the team already has and list the gaps. Artifact: Review and Research Briefing.
2. **Brief before proposal.** `solution-brief`. The brief is the single source every later artifact is generated from. Nothing client-facing is generated from an unreviewed brief.
3. **Personas once.** `evaluator-personas`, Job 1, from the relationship lead's intel and anything public about the named people (LinkedIn, patents, talks). Read the RFP as those people would.
4. **Pass, fold, repeat.** `evaluator-personas` Job 2 on v1; fold the blessed fixes into v2 with a change log. Expect the misses to shrink and change kind each round: substance, then wording, then structure, then client-facing tone.
5. **Two editorial passes.** `slop-audit`, both passes (ISL edit, then slop), before anything goes to the team.
6. **Price from the deliverables.** `price-benchmarking`. Model the economics from the brief's shape, competitors at their current behavior (Big Four at competitive, not list), keep contingency internal. Grid only for re-runs.
7. **Team review.** The team comments in Word and meets. Then `review-capture`: comments captured, transcript synthesis (settled, owed with owners and dates, what changes), and the source catalogue of whatever folders arrived. Decide the two or three open calls before generating anything.
8. **Brief v2 (or v5).** `solution-brief` again, rescanning the catalogued sources and prioritized visuals. Add accelerators described by what they do, never by tool name. Pass again.
9. **Generate the Lovable.** Write the master build prompt with full client copy and `draftMode` badges for pending items, then per-section prompts (scorecard content with representative hypotheses, never "unknown"). Build fresh in a new Lovable project.
10. **Pass the Lovable.** `evaluator-personas` on the site export; client-facing copy has a higher losing-phrase risk than a brief. Ship the fixes with `lovable-fixes-prompt`. Repeat until the pass finds only sentence-level items.
11. **Score and package.** `pursuit-scoring` on the whole, then `submission-package` to produce the documents the RFP asked for in the Slalom template, with every pending item resolved and the owed list handed back.
12. **After downselect.** `orals-working-session` from the client's agenda email; persona pass on the deck; `lovable-fixes-prompt` for the deck route.

## Rules that hold across steps

- Proof points carry an owner and a date until approved; unapproved figures do not travel. Unapproved client names are anonymized without geography.
- No speed percentages or headcounts as evidence.
- Every open call has a position, an owner and a date before generation. Brackets in a brief become hedges in a proposal.
- The documents the RFP asked for are the submission; the Lovable is the companion.
- Client and pricing data stay inside Slalom systems; nothing is pasted into external tools.

## Prompt pack for a protégé

When asked for the prompts, hand over the sequence as the user would type it, one line per step:
"Review the RFP. Do external research." → "Build the solution brief." → "Build personas for <client>; likely reviewers are: …" → "Run a persona pass against the brief." → "Fold fixes in and build v2." → "Edit for AI language; make this lean and winning." → "Look for AI slop." → "Run a price benchmarking pass." → "Capture all comments." → "Analyze the brief and comments alongside the transcript." → "Catalogue these documents before v2." → "Build v2 after rescanning all source material." → "Run a persona pass." → "Generate the Lovable prompt and visuals library." → "Evaluate the site as personas; give me a Lovable prompt." → "Score it against the RFP and build the package." → (after downselect) "Add a working-session section from this email."
