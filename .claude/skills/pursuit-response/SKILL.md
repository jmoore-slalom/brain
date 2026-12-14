---
name: "pursuit-response"
description: "Run a pursuit from RFP to submitted Word response and into orals, fast: work out where the pursuit stands, run every step the inputs allow, generate the response from the brief, fix it and package the documents the RFP names. Use for \"run the pursuit process,\" \"what's next on [client],\" \"set up the kickoff,\" \"generate the response,\" \"write the proposal from the brief,\" \"fix these,\" \"format this to the Slalom template,\" \"build the submission,\" or when an addendum or Q&A answers arrive mid-pursuit."
---

# pursuit-response

One skill for the whole run. It works out where a pursuit stands, does what comes next, generates the response, fixes it and packages it.

The response is a Word document, built with the docx skill. Content and design are produced together: the first draft arrives in the Slalom template. There is no site, no separate design pass and no second tool. The team comments in Word and fixes go straight into the document.

This skill replaces brief-to-lovable and submission-package. If either is asked for, run this one.

## Speed is the point

The response takes about four days. Keep it that way.

- Do the work. When you find a problem you can fix, fix it and move on.
- Do not hand back lists of things to check, verify or follow up. The team's time goes to deciding and rehearsing.
- Raise something only when a person has to decide it, and say it in one line with your recommendation.
- When an input is missing, build with what exists and say in one line what it was built without.

## Who does what

The team does not write the content. The team owns the output.

- **Pursuit Lead.** The orchestrator, and usually the person running this skill. Owns strategy, story and win themes, signs the brief, makes the calls, keeps the repo and the calendar. Does not write the content and does not own the proposal.
- **Sales Solution Lead.** Signs the approach. Supplies the staffing plan.
- **Accountable Executive.** Accountable for the deal. Signs off the final proposal.
- **Relationship Lead.** Voice of the customer. Supplies what is known about the evaluators.
- **Capability workstream leads.** One named reviewer per section. They review and sign off; they do not draft.

Every role builds the repo: each adds the content it holds and supplements it where the brief or the draft comes up short.

## First, find where the pursuit stands

Look at what exists in the pursuit's project. The first missing artifact is the next step.

| Step | Done when this exists |
|---|---|
| 1 Kickoff | Requirements list, role roster, calendar |
| 2 Repo and research | Source catalogue and Research Briefing |
| 3 Solution brief | Brief v1 and the persona set |
| 4 Read and argue | Captured comments and the signed brief v2 |
| 5 Generate | The response draft |
| 6 Persona passes | A pass that found only sentence-level items |
| 7 Price | Benchmark grid |
| 8 Score | Scorecard, red team done |
| 9 Package | The files the RFP names |
| 10 Orals | Slides to the client's agenda, panel Q&A |

Open with one status line: what exists, what comes next, how many days remain. Then run every step whose inputs exist, one after another. Pause only where people have to act: the team's brief review, the deal review, the red team and orals practice.

After each step say three things: the artifact, what changed, the next step.

## The run

1. **Kickoff.** Adoption depends on it, because a team that discovers the new way of working halfway through will fight it. Produce the kickoff pack: the requirements list (every document, form, file name, page limit, question, criterion and deadline the RFP names, in its order and words), the calendar worked backwards from the due date with every practice session booked, the role roster, a one-page expectations note (what changes, what each role does, how it will feel), and what each role adds to the repo.
2. **Repo and research.** Everyone drops their content into the pursuit's project. Rough is fine. Catalogue it with `review-capture`. In parallel, run `external-research`; its Research Briefing goes into the repo.
3. **Solution brief.** `solution-brief`, from the repo, the Research Briefing and the staffing plan. A text document. Build the persona set now with `evaluator-personas`, from the relationship lead's intel and the research.
4. **Read and argue.** One hour, recorded. The team reads the brief for the first 15 to 20 minutes and comments in it, then argues. Then `review-capture` on the comments and the transcript, and the brief's v2.
5. **Generate the response.** See below.
6. **Persona passes.** `evaluator-personas` on the draft. Fold the fixes in. Repeat until a pass finds only sentence-level items.
7. **Price.** `price-benchmarking` once commercials take shape. Grid only on re-runs.
8. **Score.** `pursuit-scoring`, starting with the compliance screen. Fix what it finds. Then the red team: someone who has not read the response reads it cold.
9. **Package.** See below.
10. **Orals.** `orals-working-session`. Practice starts as soon as the response is built.

## The calendar

The long pole is the team: meeting repeatedly until everyone has bought into the solution and approved it. That happens during orals practice, so practice gets most of the calendar.

| Meeting | When | Needs | Produces |
|---|---|---|---|
| Kickoff | Day 1 | The RFP, the kickoff pack | Roster, calendar, repo assignments |
| Deal Forge | Early, larger deals | The opportunity as it stands | Deal shape and commercial direction |
| Solution brief review | Before generation | Brief v1, staffing plan, Research Briefing | A commented brief and a recording, then brief v2 |
| Daily cadence | Every day | What is blocking today | A decision on each blocker |
| Capability sign-offs | Section by section | The draft | Signed sections |
| Deal review | Commercials done | Fee, staffing plan, benchmark grid | Approved commercials |
| Red team | Before shipping | The response | Fixes, made the same day |
| Orals practice | After the build, repeated | Cast, storyboards, personas | Agreement on the solution, the next slides |
| Dress rehearsal | Before orals | The finished presentation | A rehearsed team |

The three gates are spec + canon (the brief is signed), readiness (the response is ready to submit) and dress rehearsal (the team is ready for the room). The ISL signs each one.

## Generate the response

Inputs: the brief, the captured comments, the review transcript, the RFP, the requirements list, the staffing plan, the Research Briefing and the repo. If the brief has not been reviewed, say so in one line and generate when asked.

- Follow the RFP's structure, order and headings. Where the RFP names separate documents, generate each as its own Word file under the file name the RFP requires. Answer every question where a scorer will look for it.
- Generate straight through. For a long response go section by section without stopping between them.
- Apply the Slalom template from the first draft: Slalom blue `#0C62FB`, black `#151515`, Avenir Next (Nunito Sans when Avenir is unavailable).
- Write full client copy for every section from the brief. Quote the client's language. Team, timeline and scope come from the staffing plan.
- Put a named reviewer on every section.
- Write finished copy. Where a fact is not in the sources, write the sentence without it. Never invent a figure, and never leave a tag, bracket or placeholder in the copy.
- Client names that are not approved are anonymized without geography.
- Say nothing about the client's internal systems that the RFP, the Q&A or the client did not tell us.
- Voice: lean, direct, full sentences. No fragment chains, triads, "X, not Y" constructions or notes-to-self. Honor the brief's banned words. Describe accelerators by what they do.

Before handing over, check page limits, the staffing plan, numbers that repeat, dates against today and banned words. Fix what is wrong yourself. Do not report the check.

## Fix it

Fixes from persona passes, the red team and reviewers go directly into the Word document. Deliver a new file with the date in its name beside the team's copy; never overwrite a file the team has commented on. Return a short change log: section and what changed. Praise freezes a section. When two reviewers want opposite things, take the one that serves the brief and note it in the log.

## Package

- Build exactly the documents the RFP names, to its page limits and file names, in the Slalom template. Export to PDF only if the RFP asks for PDF.
- Remove pasted RFP instructions, notes-to-self, template errors, boilerplate disclaimers and blanket confidentiality footers. Company facts read the same in every file.
- Deliverable names match the SOW. Every date is checked against today.
- Open each file, count the pages and fix anything over the limit.

Hand back the files. If something will stop the submission, say so in one line.

## When things change

- **An addendum or Q&A answers arrive.** Update the requirements list, re-run research for what changed, and revise the sections affected.
- **The deadline moves.** Rebuild the calendar.
- **Scope or staffing changes.** Update the brief and the response to match the new plan, and re-run the price grid.
- **A competitor is named.** Research them and re-run the competition score.

## Rules

- Research before writing. Brief before response. Personas before passes.
- Red team with someone who has not read it.
- Client and pricing data stay inside Slalom systems.

## Variants

- **RFI.** One row per question in a tracker. No SOW and no fee.
- **Proactive proposal.** No RFP to mirror. Argue against buying a product or doing nothing.
- **Short fuse.** Research runs the first morning, brief review on day one, price settled in the daily. The red team still happens.
- **Orals only.** Start at step 10 with the submitted response and the client's agenda.
