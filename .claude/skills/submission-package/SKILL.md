---
name: "submission-package"
description: "Assemble the RFP-compliant submission PDF from the brief and the Lovable site in the Slalom template: two-page Executive Approach, Draft SOW with appendices, Commercial Model, supporting detail. Use when asked to \"format this to the Slalom template,\" \"build the PDF,\" \"fix the pending bubbles,\" or when the RFP names the documents it wants."
---

# submission-package — the documents are the submission; the site is the companion

RFPs name the documents they want and the page limits they carry. A printout of the proposal site scores as a missing Executive Approach. This skill builds the package the RFP asked for, in the Slalom template, with every pending item resolved, and hands back what a human still owes.

## Inputs

The RFP (for the required documents, page limits, questions and dates); the latest site export or brief; the latest persona pass or score; the Slalom brand template if one is in the connected folders (a `.potx` gives colors, fonts and the wordmark: Slalom blue `#0C62FB`, black `#151515`, cyan `#1BE1F2`, coral `#FF4D5F`, lavender `#C7B9FF`, lime `#DEFF4D`, Avenir Next; substitute Nunito Sans when Avenir is unavailable).

## Structure (adapt to what the RFP names)

1. **Cover.** Wordmark, title, prepared-for, submitted date, Slalom contact, contents, validity period.
2. **Part 1 — Executive Approach**, to the RFP's page limit exactly. Page 1: the story paragraph, the pull quote, the decision box in the client's words, methodology with Week 0 and the week-by-week table (focus, what happens, produces). Page 2: deliverables table whose names match the SOW, team table with allocations, the commercial box, why-us in three short cards, pointers to the appendices. Map deliverables to the RFP's pillars in one line.
3. **Part 2 — Draft SOW** in the client's own SOW form and order, with the candidate-question responses as Appendix A. Brackets are execution blanks ("assigned at execution," "five weeks from the SOW Effective Date"), never PENDING badges.
4. **Part 3 — Commercial Model**, one page: the fee stated once, milestones, included / terms / why the number / not included. If the team decided against optional services, remove them everywhere (SOW payment section, assumptions, exclusions, hero tiles) and say "by change order."
5. **Part 4 — Supporting detail.** The harness or method, the scorecard with its hypothesis label and sources, measures, anonymized recent work (no geography), capability list. Clearly outside the page-limited part.
6. **Part 5 — Working-session slides**, when a follow-up meeting is scheduled (see `orals-working-session`).

## Build

- Author as a single HTML file with inline CSS and `page-break-before` per part; render with headless Chromium to US Letter with header (response title, submitted date) and footer ("Slalom · Confidential; prepared for <client>", page n of N). Check the page count after every content change; the Executive Approach must land on exactly its limit, so trim copy rather than shrink type below 8.5pt.
- Fold in the latest persona pass fixes while building; do not ship two versions of a sentence.
- Resolve every pending item: dates, SOW number, term, location, contact, candidate answers. Where a fact is unknown, write the execution blank and list it under "owed."
- Remove notes-to-self, team names if not approved (roles stand), and any unapproved client names (anonymize without geography; add "client names and references available on request").
- Strip or crop internal method graphics of pills and chevrons that imply a Phase 2 ("Execute").

## Then score it

Run `pursuit-scoring` on the finished package and deliver the scorecard as a separate internal PDF: against the RFP's questions and pillars, like their matrix (weights inferred and labeled), against the competition, and evaluator math (dates against today, fee against hours, milestones that sum, staffing against the fee narrative, tallies that add up, numbers consistent across pages). Close with the three moves that change the score most.

## Hand back

The package PDF, the score PDF, and a short list of what humans owe before the deadline with owners: client-name permissions, case-study confirmation, the cover-email date rule, and the instruction to attach the documents, not just the site link.
