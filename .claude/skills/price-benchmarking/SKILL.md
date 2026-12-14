---
name: "price-benchmarking"
description: "Benchmark a Slalom proposal against what likely competitors would bid for the same scope, model their assumptions and deal strategies, and turn that into a defensible pricing position. Use when someone says \"benchmark pricing,\" \"benchmark this against boutique / Big 4 / offshore,\" \"what would [competitor] price this at,\" \"are our numbers defensible,\" \"where do we sit on price,\" \"give me the low end of the range,\" \"think about this with an AI lens,\" \"benchmark the rate card,\" or uploads a pricing tool, proposal, deal review deck, or brief and wants to know how the number will land against the field. Also use to re-benchmark after scope or staffing changes (grid only) and to pressure-test a fixed fee before it goes in a deck."
---

# Price Benchmarking for Slalom Pursuits

Benchmark a Slalom proposal against what likely competitors would bid for the same scope, model the assumptions and deal strategies those competitors use, and turn that into a defensible pricing position. Built from Slalom pursuit work (Vizient, McKesson AIM 28, P66 PQuery, Dimora, PrimeSource, T4 Modernize-to-Multiply).

## When to use

Trigger on: "benchmark pricing," "benchmark this against boutique / Big 4 / startups / offshore," "what would [competitor] price this at," "are our numbers defensible," "where do we sit on price," "give me the low end of the range," "think about this with an AI lens," or when a pursuit team uploads a pricing tool, proposal, deal review deck, or brief and wants to know how the number will land against the field.

Also use to re-benchmark after scope or staffing changes, and to pressure-test a fixed fee before it goes in a deck.

## Operating principles

1. **Benchmark the same scope, not the same price.** Every competitor number is "what would they charge to deliver *this* scope with *their* staffing shape and rate card." Never compare against a generic project-cost article.
2. **Derive our implied economics first.** Total fee, hours, average FTE, duration, blended rate (ABR), $/week, margin. Competitor bids are modeled off these anchors.
3. **Show ranges and the low end separately.** Teams need the full band for positioning and the floor for "what's the number I'm actually up against."
4. **Cite every rate.** Use 2026 (or current-year) sources; label anything older. Estimates are flagged as estimates. Never invent a competitor's rate card.
5. **Apply the AI lens explicitly.** Since 2025, every competitor category is passing AI-delivery savings through to price. A benchmark without an AI adjustment reads as pre-AI pricing.
6. **Internal hygiene before external comparison.** If the pricing tool has empty models, duplicated leadership, or #VALUE! errors, the benchmark is meaningless. Fix the inputs first.
7. **Concise output.** Grid first, positioning notes second, recommendations third. No preamble. A re-run or quick update is the grid only.

## Inputs to gather

Ask only for what's missing; pull the rest from uploaded files.

- **Our proposal**: scope, deliverables, duration, phases, in/out of scope, fixed fee vs T&M
- **Pricing tool / staffing plan**: roles, levels, hrs/wk, rates, margin target, ABR (Slalom's Global Pricing & Cost Estimator Tool has Staffing Plan, Summary, Client Rate Card, and SOW tabs — read all four; Summary breaks if Client Role dropdowns are unset)
- **Client context**: industry, size, RFP evaluation criteria and weights, stage (RFP, two-stage, sole-source, orals), budget signals, incumbent
- **Competitor set**: named competitors if known; otherwise default archetypes below
- **Deal shape**: single SOW, à la carte sections, options (e.g., Option 1 / Option 2), retainer, AMS tail, or a rate card with no fee (see Rate-card bids)

## Method

### Step 1 — Implied economics of our bid

Compute and state:

| Metric | How |
|---|---|
| Total fee | From Summary tab or proposal |
| Total hours | Sum of Staffing Plan |
| Average FTE | Hours ÷ (weeks × 40) |
| Blended rate (ABR) | Fee ÷ hours |
| $/week run-rate | Fee ÷ weeks |
| Margin | From Summary; note target (typically 55%) vs actual |
| Leadership load | $ and hrs of Director/SP/MD roles vs delivery seats |

If no pricing tool exists yet, build the hours from the brief's deliverables and phases, state the assumptions on the grid, and label the result a model. If only a fee and duration are known, back into hours at 3.5 / 4.5 / 5.0 FTE and show the implied ABR at each — that's the sensitivity the team needs.

Flag hygiene issues immediately: empty workstream models, full-time leaders where the deal assumes shared leadership, ABR spread across workstreams presented side by side (e.g., $309 vs $365 vs $464 will get noticed), combined models that must be presented separately, unclear whether options are inclusive or additive, no bundle-discount structure despite a "buy more, pay less overhead" story.

### Step 2 — Define the competitor set

Default archetypes (add named firms when known):

1. **Big Four / strategy-adjacent** (Deloitte, PwC, EY, KPMG, Accenture Strategy)
2. **Global SI / offshore majors** (Accenture, Infosys, TCS, Wipro, Cognizant, HCL, Capgemini)
3. **Boutique specialists** (senior-led, 20–200 people, domain or platform focus)
4. **AI-native startups / outcome-priced firms** (Mechanical Orchard, Blitzy, agentic modernization shops, vertical AI startups)
5. **Nearshore / LATAM shops** (when cost-led delivery is plausible)
6. **Platform vendor or in-house** (Microsoft, AWS, Salesforce PS; client's own team) — the "do nothing / self-serve" competitor
7. **Aggressive outlier** — any of the above bidding 30–40% under its own floor to buy a reference logo

### Step 3 — Research current rates

Run web searches per archetype and per scope type. Effective query patterns used before:

- "[archetype] consulting hourly rates 2026"
- "AI consulting cost guide 2026 by firm size"
- "Big 4 blended rate [service line] 2026"
- "offshore / nearshore software development rates by country 2026"
- "[scope type, e.g., legacy modernization, Copilot rollout, data engineering MVP] cost 2026"
- "[named competitor] pricing model outcome-based"
- "consulting outcome-based pricing 2026" / "AI billable hour erosion"
- Vendor programs that offset price: "AWS MAP funding," "Microsoft partner funding," etc.

Reference bands observed across 2026 pursuits (verify each time; they shift):

| Archetype | Blended $/hr | Staffing shape | Notes |
|---|---|---|---|
| Big Four | $200–600 (scope-dependent: $200–350 on large multi-year rollouts, $400–600 on short strategy/governance sprints) | Partner + pyramid, +25% headcount vs Slalom | $2,000–3,500/day per consultant; 5-person team ≈ $1.5M / 6 mo |
| GSI / offshore major | $50–120 (blended w/ offshore) | Large onshore/offshore ratio 20/80–40/60 | $25–75/hr for pure AMS |
| Boutique | $100–300 | Senior specialists deliver directly, no pyramid | 25–35% under Slalom, thinner breadth |
| AI-native startup | $60–200 effective, or fixed/outcome | Small, tool-heavy | POC $60–100K, MVP $150–300K, defers integration |
| Nearshore / LATAM | $40–90 | Dev-heavy | Little governance/OCM capacity |
| Slalom (observed) | $145–430 depending on shape | Senior pods, 55–58% margin | ABR $169–309 on senior-pod deals; $362–430 on short strategic sprints |

### Step 4 — Model competitor bids

For each archetype, apply their rate band **and** their staffing behavior to our scope:

- Big Four: model two cases. List: same scope × 1.25 headcount × their rate, typically 1.5–2× Slalom. Competitive: the bid they have been making through 2026, with offshore and AI delivery and partner investment hours, landing close to the boutique band. Use the competitive case as the comparison. Use list only with evidence that this deal is being bid at list, and say what the evidence is
- GSI/offshore: same hours, blended offshore rate, +15–20% for onshore governance layer
- Boutique: same or fewer hours (senior delivery), their rate
- AI startup: **narrower scope** — price the POC + MVP they'd actually propose, and list what they quietly drop (enterprise integration, SME workshops, change management, roadmap)
- Outlier: 30–40% below the lowest credible category floor

Then apply the **AI-delivery adjustment**: shift all competitor bands down 10–20% for AI pass-through (Big Four and GSIs are already doing this in 2026), and show a Slalom AI-adjusted option (visible 10–25% hour reduction from accelerators at held margin).

Output two grids:

**Full range**
| | Engagement A — Slalom $X | Engagement B — Slalom $Y |
|---|---|---|
| Boutique | low–high | low–high |
| AI startup | low–high | low–high |
| Big Four | low–high | low–high |
| Offshore/GSI | low–high | low–high |
| Aggressive outlier | single figure | single figure |

**Low end only** — same rows, floor values. Teams ask for this; produce it without being asked when a decision is imminent.

State where Slalom sits in one line: e.g., "mid-market: below Big Four floor, ~1.7× boutique, roughly half a Big Four bid."

### Step 5 — Competitor assumptions and deal strategies

This is the section pursuit teams most under-invest in. For every archetype, state what they assume and how they'll play the deal.

**Big Four**
- *Assumes*: client is buying assurance and brand; procurement will negotiate 10–20% off list, so they quote high; scope will grow; a partner relationship at the C-suite unlocks follow-on.
- *Deal strategy*: lead with credibility and risk reduction, not price. Bring a pyramid and defend it as "coverage." Offer rate-card discounts and "investment" hours rather than lower scope. Bundle in tools/accelerators. Increasingly use offshore and AI delivery to bid below historical bands while preserving margin. In two-stage RFPs, they price stage 1 low to reach stage 2.
- *Vulnerabilities*: cost of pyramid; junior delivery; slow to reshape; hours-based story reads as pre-AI.

**GSI / offshore majors**
- *Assumes*: the deal is won on TCO; the client will tolerate offshore ratios if governance is onshore; long duration is good (annuity).
- *Deal strategy*: anchor on lowest blended rate and "productized" delivery. Push multi-year terms and AMS tails. Bid an FTE factory and move up-market with agentic platforms. Accept thin margins on year 1 to land the account.
- *Vulnerabilities*: change management, executive access, speed, contextual judgment; declining-price AMS shapes they cannot follow.

**Boutiques**
- *Assumes*: senior people delivering directly beat a pyramid; client values depth over breadth; they can undercut 25–35% because overhead is low.
- *Deal strategy*: price sharp, staff lean, name the actual people, lead with domain proof. Often fixed-fee. Avoid governance/OCM/integration they can't staff, or subcontract it.
- *Vulnerabilities*: breadth across strategy + architecture + engineering + change; enterprise assurance (security, procurement, insurance); bench depth if scope grows.

**AI-native startups / outcome-priced firms**
- *Assumes*: the buyer wants proof fast; their platform does the heavy lifting; enterprise integration is "phase 2"; a logo is worth a discount.
- *Deal strategy*: fixed-fee POC ($60–100K) then MVP ($150–300K), per-outcome or subscription pricing at an effective $60–120/hr, big compression claims ("70% faster"). Scope narrowly, defer integration, workshops, and roadmap. Platform lock-in is the real price.
- *Vulnerabilities*: enterprise governance, security review, static-scan/accuracy risk, no capacity for change at scale, key-person risk, vendor durability.

**Platform vendor / in-house / self-serve**
- *Assumes*: the client can do part of this with vendor tooling and its own team (e.g., Copilot Studio, AWS Transform).
- *Deal strategy*: vendor funds partner services (MAP, ECIF-style programs) or bundles adoption tooling free with licenses; client CIO asks "why pay for rollout."
- *Vulnerabilities*: governance, security, agentic architecture, change at scale — the durable premium sits here.

**Aggressive outlier**
- *Assumes*: a flagship reference in this industry is worth losing money on.
- *Deal strategy*: 30–40% below any category floor, often with a narrow reading of scope or heavy reliance on client staff. Plan for one of these in every competitive AI deal in 2026.

**Cross-cutting 2026 market assumptions competitors are pricing in**
- Billable-hour erosion: clients know consultants get ~30% internal AI time savings; McKinsey ties ~25% of fees to outcomes. Expect the evaluation to ask "how does your own AI use reduce these hours?"
- Category convergence: Big Four bid down with offshore + AI, GSIs bid up with agentic platforms, startups scale into enterprise scope. Bands are less stable than a year ago.
- Commoditizing scope: rollout/configuration work is increasingly self-serve; premium migrates to governance, security, architecture, and change.
- In-housing: enterprises absorb agentic capability faster; long monolithic terms are the biggest exposure.

### Step 6 — Position Slalom

Use the grid and the assumptions to write three to five positioning moves. Patterns that have worked:

- **Price against the wedge.** Name what the cheaper bid omits (integration, workshops, OCM, governance) and show the price of our scope minus those items so the comparison is honest.
- **AI-adjusted option.** Offer a visible accelerator-driven hour reduction (10–25%) at held margin; a 45–58% margin gives room to do it.
- **Outcome-linked slice.** Tie a fee slice to the RFP's own metric (e.g., 70% active usage) — turns the industry's margin-compression trend into a differentiator.
- **Modular off-ramps and re-commit gates** instead of one monolithic term; fixed-fee phases with a creditable Phase 1 (e.g., 50% creditable).
- **Senior pods, no pyramid** (6–8 people, ~60/40 onshore/nearshore, blended ~$170–310) — defensible against Big Four cost and boutique breadth.
- **Declining-price AMS** as an outcome subscription — the one price shape FTE factories can't follow.
- **Shared leadership** across workstreams: price leadership once in the master commercial; workstream SOWs carry doers only.
- **Bundle tiers** when selling à la carte sections (2 / 4 / all), with the combined price ~15–20% lighter than the sum.
- **Vendor funding offsets** (AWS MAP $150–300K, Microsoft programs) validated in Phase 1.
- **Scope-increment rule**: if the client adds scope the cheaper bids excluded, market bands justify a 25–40% increment rather than absorbing it.

Close with one stance line for the deck, written from the grid as it came out. Where the Big Four bid competitive: "complete scope at a boutique-band price, AI-adjusted hours shown." Only where the list case holds: "~20–40% under a comparable Big Four bid." Contingency stays internal and never appears in a client-facing number.

### Step 7 — Outputs

Choose based on the ask; default to the first.

1. **Chat grid + notes** — full-range grid, low-end grid, 3–5 positioning bullets, sources. Under 300 words.
2. **Pricing memo (.docx)** — implied economics, competitor bands, modeled bids, AI-landscape section, "what changed" if a v2, takeaways. Use the docx skill.
3. **Companion page (HTML)** — when the pursuit already has a brief/deal page; match its badge system for open inputs.
4. **One slide** — comparison strip for the pursuit deck: Slalom vs four archetypes, low/high bars, one-line stance.
5. **Team discussion list** — when pricing tools are inconsistent: places to optimize, decisions needed, owners.

Always end with a Sources line linking every rate source.

## Rate-card bids

When the client asks for hourly rates by title and location and there is no scope to price (a work-order contract, an RFI rate card), there is no fee to benchmark. Benchmark the card. For each title the client listed, in their wording, show our rate against each archetype's band for that title and location. Fill every row they listed. State the weight price carries in the evaluation and size the effort to it: at 10 points of 100, sit inside the regional band and stop. Where rates are fixed for a multi-year term with no escalation, price to the midpoint year. Output is one grid: title, location, our rate, band low, band high, position.

## Prompt sequence for the team

Paste these in order; each builds on the last.

1. `Benchmark pricing for [proposal/pricing tool] across boutique firms, AI startups, offshore majors, and Big Four. Start with our implied blended rate, hours, and FTE.`
2. `Give me the grid with the low end of the range.`
3. `Think about this in the context of the current AI landscape.`
4. `Adjust the pricing benchmark based on this.`
5. `What assumptions and deal strategies is each competitor likely using on this deal? Where are they vulnerable?`
6. `Propose a staffing model and pricing that positions us against them — with an AI lens.`
7. `Show me places to optimize in our pricing tools and structure a bulleted list of things to discuss with the team.`
8. `Give me this as a one-slide comparison for the pursuit deck.` / `Draft it as a pricing memo.`

Re-run 1–4 whenever scope, duration, or staffing changes, and once more against the final scope before packaging. A re-run returns the grid only: both grids, the one-line position, and what moved since the last run. No memo and no positioning notes unless asked.

## Guardrails

- Never state a competitor's actual bid unless the client disclosed it; everything else is "modeled" or "likely."
- Rate sources must be dated; prefer current-year guides, firm disclosures, Fishbowl/Glassdoor-type signals only as corroboration.
- Keep client and pricing data inside Slalom systems; do not paste rate cards into external tools.
- If pricing tools are incomplete, say so first and quantify the gap before benchmarking.
- Flag when the recommended move (outcome-linked fees, declining AMS) needs Deal Desk or finance approval.
