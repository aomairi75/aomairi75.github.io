---
name: "presentation-speaker-guide"
description: "Turn a tender presentation deck (.pptx) plus the project's proposal and RFP into a plain-language study guide with per-slide speaker notes, guardrails and Q&A holding answers."
---

# Presentation Speaker Guide

Produces a study guide that lets a non-technical presenter deliver a technical clarification session confidently and safely. The presenter does not need to be technical; they need to tell the story clearly, stay inside what was submitted, and know when to hand a question over.

## Step 1: Gather the full project context first

Before writing anything, collect every source available in this project and chat. Read each one in full.

| Source | What to take from it |
|---|---|
| Presentation deck (.pptx) | Slide order, content, figures, logos, names, hidden slides. Required. |
| Client invitation / agenda letter | Exact agenda topics, order, timings, session date, attendees, format rules. |
| RFP / tender document | Objectives section, challenges section, scope, requirements, section numbers, timeline, SLA and support terms. Required. |
| Evaluation criteria | What evaluators score, so Say lines map to scoring lines. |
| Addenda and clarification Q&A | Changes to scope, wording or dates that override the original RFP. |
| Submitted technical proposal | Every claim, figure, team name and commitment. The source of truth for what may be said. Required. |
| Commercial proposal / price summary | Year-one and recurring price, VAT, discounts, optional items, exclusions. |
| Team CVs and partner profiles | Roles, credentials, which logos and references each CV supports. |
| Project instructions | Standing rules for this bid (naming, positioning, what not to mention). |
| Earlier chats in this project | Decisions already made (e.g. timeline choice, platform naming, risk positions). Search them for the bid's key topics. |

Then tell the user, briefly, which sources were found and which are missing. If the deck, RFP or proposal is missing, stop and ask for it. For other missing items, ask once, and if the user wants to proceed, continue and note in the guide which checks could not be made (e.g. "No price summary provided: money boundaries not verified").

Only use sources in this project and chat. Do not assume content from other projects.

## Framing

A clarification session is not a sales pitch. The client has read the proposal and is testing whether the team understands what it submitted and can deliver it. Every line must be traceable to the proposal, tender or addenda. Nothing new is promised.

## Step 2: Write the guide

### 1. Header
Title, date, presenter name, one-sentence purpose: "Every slide in plain words, with what to say and a fallback line." Explain the per-slide labels.

### 2. One picture for the whole system
Choose one everyday analogy that fits the whole solution (e.g. a national library, a hospital, an airport). Build a two-column table mapping each analogy element to a system component: data intake, validation, classification, metadata, audit trail, existing client systems, API gateway, dashboards, external reporting, hosting/residency, and the core platform. Refer back to this analogy in the technical slides.

### 3. Per-slide notes, grouped by the client's agenda
Follow the agenda from the invitation letter (or RFP if no letter) word for word: same section names, order and timings. Each section heading shows its time window. If the deck order differs from the client's agenda, flag it at the top of the guide.

For every slide:

- **Heading:** `Slide N · Short name (~duration)`. Add cues such as "cut first if running late" or "hand to [expert] if he presents". Slide durations must add up to the section's time.
- **Embed the actual slide image** rendered from the deck. Never leave a placeholder; if rendering fails, stop and fix it before continuing.
- **In plain words:** 2–5 sentences explaining what the slide means, defining every acronym and technical term in everyday language (one short analogy where useful). For the presenter's understanding, not to be read aloud.
- **Say:** the spoken script in first person plural, natural sentences, sized to the slide's duration. Cite tender section numbers where it helps evaluators score.
- **If you forget everything:** one fallback sentence, for the key slides.
- **If asked "...":** likely evaluator questions with a short, safe answer, or a pointer to a numbered holding answer.
- **Tip / warnings** where relevant: which colleague to hand questions to, and anything on the slide that must not be read aloud.

Divider slides get only a one-line Say transition.

### 4. Map to the tender's own lists
- **Objectives:** on the slide covering objectives, give one answer per RFP objective, in the RFP's order and wording.
- **Challenges:** on the slide covering challenges, give one answer per RFP challenge, in order; mark any challenge the team added.
- **Evaluation criteria:** make sure each scored criterion is addressed by at least one Say line, and note which slide covers it.
- **Addenda:** where an addendum changed a requirement, the Say line uses the amended version.

### 5. Verification guardrails (apply to every slide)
- Compare every figure, claim, logo and name on each slide to the proposal. If something is on the slide but not in the proposal, tell the presenter not to read it out.
- Flag over-committing wording on slides (e.g. "at no additional cost", value-adds not in the submitted bid) and give the line to say instead.
- Never quote performance or accuracy percentages the proposal does not commit to.
- Flag inconsistencies between slides, CVs, proposal and earlier project decisions (e.g. a logo a CV does not support, an editing error in a reference, a timeline the RFP states inconsistently) with the line to use if raised.
- Apply standing rules from project instructions and earlier chats (e.g. products not to name).
- Make scope boundaries explicit: integrated vs supplied, excluded from price, confirmed in design, handled through change control.
- State the prime's single accountability and each partner's role clearly.

### 6. Hidden slides
List each hidden slide, when to show it, and the one-line answer it supports. Note anything not to mention.

### 7. Holding answers
Numbered answers to the predictable hard questions: what is in or out of price, support coverage, timeline choice, onsite resources, licences, partner risk. Per-slide notes refer to these by number; every number referenced must exist here.

### 8. Money boundaries
Numbered list from the commercial proposal: year-one and recurring price with VAT and discount basis, optional items quoted separately, items not in price, and the change-control rule.

### 9. Safe phrases
Three or so hand-off lines for questions beyond the presenter: bringing in the solution architect or subject-matter lead, deferring to the design phase against the relevant tender section, or confirming in writing through the clarification process. Frame them as signs of a well-run team.

### 10. Study plan
A timed plan of about two hours: learn the analogy table, rehearse the most technical sections using the "If you forget everything" lines out loud, skim the rest via "In plain words", memorise money boundaries and safe phrases, then one timed full run aiming under the allotted time.

## Style
- Plain, short sentences. Define every acronym once in plain words.
- No marketing language in Say lines.
- Use the client's terminology for its departments, systems and documents.
- Names and titles exactly as in the proposal.

## Output
A document (Docs artifact by default; PDF or Word if asked) with slide images embedded.

Before delivering, check:
- Every slide covered, no image placeholders.
- Section headings and timings match the client's agenda; slide durations add up.
- Every RFP objective and challenge answered; every evaluation criterion covered.
- Every holding-answer number referenced exists.
- Every figure in a Say line appears in the proposal or commercial summary.
- A short note lists any sources that were missing and which checks that affected.