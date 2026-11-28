---
title: Pre-Sales Claude Toolkit
layout: guide
type: Claude skill
status: Live
order: 1
featured: true
topics: [claude-skills, pre-sales]
icons: [claude, md, pdf]
updated: 2026-11-28
read_minutes: 20
what_it_does: Five Claude skills and a standard project setup that help a bid team understand a tender, assess partners, draft, check and present.
lead: "A complete guide to the Claude skills, project instructions and prompts I use to read tenders, check partners, draft proposals and verify them before submission. Everything on this page is free to copy and adapt."
why: In a tender, one wrong fact can disqualify a bid. I wanted Claude to speed up the reading and drafting without inventing anything.
learned: "A skill can’t check its own work. An independent check in a fresh chat catches what the drafting chat misses. And always test on a real document: my first version cited the wrong question numbers."
---

<div class="guide-summary" markdown="1">
**In short**

- Every fact is traced back to the source documents. **Claude drafts, the documents decide.**
- Four skills, one for each stage of a bid: **RFP Deep Dive** (plus a visual version), **Partner Fit Review**, **Proposal Verification Gate** and **Presentation Speaker Guide**.
- One Claude project per tender, with short standard instructions, a living **Opportunity Brief** and a shared **Drafting Standards** file.
- Anything Claude can’t trace gets a tag such as `[TO CONFIRM]`. It never gets a plausible guess.
- The final check always runs in a **fresh chat**, so the work isn’t grading itself.
</div>

## Why I built it {#why}

I work in technical sales and pre-sales. Much of my work is tenders: reading long RFP packs, lining up technology partners, and turning it all into technical and commercial proposals.

Claude is fast at reading and drafting. The problem is that in a tender, speed is worth nothing if one fact is wrong. A clause number that doesn’t exist, a certification the partner doesn’t hold or a date from an old addendum can cost marks, or the whole bid.

My early attempts went badly. Without clear instructions, the drafts read well but mixed real requirements with plausible ones. So I stopped asking Claude to “write a proposal” and started building small, strict tools, one per stage of a bid. Each one has the same rule underneath it.

This page is the full toolkit: every skill file, the project setup, and the prompts I use around them. It’s a working tool, not a finished product. I keep changing it as I find new failure points.

## The rule behind every tool {#the-rule}

**Claude drafts, the documents decide.**

Every fact, figure, date, clause number and product claim must trace back to a source file: the RFP, its addenda, a partner’s datasheet or the project’s own brief. Earlier chats, memory and general knowledge don’t count as sources.

When Claude can’t find a source, it doesn’t fill the gap. It writes a tag instead, so the gap stays visible until a person closes it.

| Tag | Meaning | Who clears it |
|---|---|---|
| `[UNVERIFIED]` | A claim with no source in the files or in a cited web page. | Whoever owns the claim, with evidence. |
| `[TO CONFIRM: …]` | Missing information, with a note of what is missing. | The bid manager, the partner or the client. |
| `[CLAUSE?]` | A clause or section number that couldn’t be located. | Whoever drafted the line, against the RFP. |
| `[FROM CHAT – VERIFY]` | A fact given in the chat but not found in any file. | Whoever said it, with a document. |
| *[Interpretation]* | Claude’s own reading, kept apart from stated facts. | Nobody. It just has to stay labelled. |

Three more habits run through every tool:

- **Source priority.** The latest addendum beats the original RFP. The RFP beats the brief. The brief beats everything else. If two sources disagree, Claude flags the conflict and never picks one silently.
- **The pack’s own words.** Requirements, document names and abbreviations are used exactly as the client wrote them. No new abbreviations, no “improved” wording of a requirement.
- **Exact locations.** References point to a clause and page, or a spreadsheet tab and the row label printed in the sheet. Never “around section 4”.

## How the pieces fit together {#how-it-fits}

Each tool covers one stage of a bid. They share the same project, the same brief and the same rule.

<ol class="flow" aria-label="The stages of a bid and the tool for each">
  <li><span class="flow__step">Tender arrives</span><span class="flow__tool">RFP Deep Dive</span></li>
  <li><span class="flow__step">Partner sends material</span><span class="flow__tool">Partner Fit Review</span></li>
  <li><span class="flow__step">Drafting</span><span class="flow__tool">Project setup + prompts</span></li>
  <li><span class="flow__step">Before submission</span><span class="flow__tool">Verification Gate</span></li>
  <li><span class="flow__step">Clarification session</span><span class="flow__tool">Speaker Guide</span></li>
</ol>

| Stage | Tool | Where it runs | What you get |
|---|---|---|---|
| A new tender arrives | [RFP Deep Dive](#rfp-deep-dive) | A new chat in the tender’s project | A 5-line brief, where the marks are, the expected system, gaps and clarification questions |
| A partner sends their mapping or proposal | [Partner Fit Review](#partner-fit-review) | A new chat in the same project | What they really offer, their numbers rechecked, fit against the RFP, questions to ask them |
| Writing the deliverables | [Project setup](#project-setup) and [prompts](#prompts) | One chat per deliverable | Drafts with every untraceable fact tagged |
| Before you submit | [Proposal Verification Gate](#verification-gate) | A **fresh** chat | A claim register and a PASS or FAIL verdict |
| The client invites you to present | [Presentation Speaker Guide](#speaker-guide) | A new chat | A study guide with speaker notes, guardrails and safe answers |

## Before you start {#before-you-start}

You need:

- **A Claude plan with Projects and Skills.** I use claude.ai. Skills also load in Claude Code when you sign in with the same account.
- **Code execution and file creation turned on** (Settings > Capabilities). The skills use it to read spreadsheets cell by cell and recount rows, instead of counting from memory.
- **The tender documents as files.** PDFs, Word files and spreadsheets all work. Scanned PDFs read less reliably, so check any figure taken from one.
- **Permission to upload them.** Check your organisation’s AI policy and the tender’s confidentiality terms first. Some clients don’t allow their documents in outside tools.

### Install a skill

Each skill is a folder with one `SKILL.md` file inside. The download links on this page give you that folder as a ZIP, ready to upload.

1. Download the ZIP for the skill you want (links under each skill below).
2. In Claude, go to **Customize > Skills**.
3. Click **+**, then **Create skill**, then **Upload a skill**.
4. Choose the ZIP. The skill appears in your list and can be switched on or off.

If you edit a skill, keep the folder name the same as the `name:` line at the top of `SKILL.md`. Claude expects them to match.

Once a skill is on, you can call it by name (for example `/rfp-deep-dive`) or just describe the job (“help me understand this RFP”). Claude picks the skill from its description.

## Set up one project per tender {#project-setup}

Every tender gets its own Claude project. That keeps one bid’s files, decisions and chats away from another’s, which is the simplest way to stop facts leaking between bids.

Each project has three standard parts:

1. **Project instructions**: short, and the same in every tender project.
2. **00 - Opportunity Brief**: a living file with the bid’s current state.
3. **Drafting Standards**: a shared file with the writing rules, the same in every project.

My first version put everything into one long instruction block. I split it into a short behaviour block plus a standards file. The short block is easy to keep identical across projects, and the standards can grow without touching it.

### Step by step

1. Create a project. Name it so it sorts well, for example `2026-11 Tender - [short name]`.
2. Upload the tender pack: the RFP, every annex, spreadsheet and form, and any addenda.
3. Paste the project instructions below into the project’s instructions field. Replace the words in square brackets.
4. Create a file called `00 - Opportunity Brief` from the template below and add it to the project. The `00` keeps it at the top of the list.
5. Add the `Drafting Standards` file.
6. Open a new chat and run the [RFP Deep Dive](#rfp-deep-dive). It drafts sections 1 to 3 of the brief for you.

### Project instructions

Short on purpose. The detail lives in the Drafting Standards file, so the block stays the same across projects.

```markdown
# Tender project: [Opportunity name]

You support the bid team on this tender. [Company] is the bidder.

## Sources, in priority order
1. The latest addendum, clarification or corrigendum
2. The RFP and its annexes
3. 00 - Opportunity Brief
4. Drafting Standards and other files in this project
Earlier chats, memory and general knowledge are not sources.
If two sources disagree, flag the conflict. Never pick one silently.

## Rules
- Claude drafts, the documents decide. Every fact, figure, date,
  clause number and product claim must trace to a source above.
- Never invent requirements, references, certifications, quantities,
  prices or partner commitments.
- Tag what you cannot trace:
  [UNVERIFIED] a claim with no source
  [TO CONFIRM: what is missing] missing information
  [CLAUSE?] a clause number you cannot locate
  [FROM CHAT – VERIFY] a fact given in chat but not found in any file
- Mark your own readings as [Interpretation].
- Quote clause, section and page numbers exactly as the source prints them.
- Use the RFP's own words for requirements, documents and abbreviations.
- Before changing an existing file or deliverable, say what you will
  change and wait for my OK.
- Partner-confidential figures and terms never go into a client-facing
  document.
- One deliverable per chat.

## Commands
- handover: summarise this chat as text I can paste into the
  Opportunity Brief: decisions made, deliverable status, open tags
  and open questions. Facts only.
- final check: list every remaining tag in the current deliverable
  with its location, then remind me to run
  /proposal-verification-gate in a fresh chat.

## Writing
Follow the Drafting Standards file.
```

### The Opportunity Brief

The brief is the bid’s memory. Chats end; the brief stays. Update it at the end of every working chat with the `handover` command, so the next chat starts from the current state instead of from scratch.

```markdown
# 00 - Opportunity Brief: [Opportunity name]
Last updated: [date] by [name]

## 1. Client and tender reference
Client:
Tender reference and title:
Type (RFI / RFP / RFQ / pre-qualification):
Governing language:

## 2. Scope, as stated in the tender
[Stated facts only, each with its clause reference]

## 3. Partners and responsibilities
| Partner | Role (prime / subcontractor / product supplier) | Scope they cover | Status |
|---|---|---|---|

## 4. Key dates and submission
| Milestone | Date | Source |
|---|---|---|
Submission method, copies, signing and marking rules:

## 5. Decisions made
| Date | Decision | Who decided |
|---|---|---|

## 6. Deliverables and open items
| Deliverable | Owner | Status | Open tags / questions |
|---|---|---|---|

## 7. Verification gate results
| Date | Deliverable | Result (PASS / FAIL) | Notes |
|---|---|---|---|
```

### The Drafting Standards file

This is the house style for every deliverable. Mine is longer and specific to how my team works. Below is a shorter version you can start from.

```markdown
# Drafting Standards

## Working modes
- Opportunity drafting: writing content for this tender. Tender files
  and the brief are the only sources.
- Template preparation: building a reusable template. Remove every
  client, tender and partner detail; replace them with [placeholders].
- Style review: reviewing a past document for style only. Never copy its
  facts into the current bid.

## Templates
- Never edit a master template. Work on a copy.
- Keep the template's headings, numbering and styles.
- Remove leftover text from earlier bids before drafting: client names,
  dates, figures, logos and file names in headers and footers.

## Writing
- Answer the requirement in the order and wording the RFP uses.
- Lead with how the requirement is met, then the detail.
- Short sentences. Plain words. No marketing claims without evidence.
- Explain each technical term the first time it appears.
- Use the client's names for its departments, systems and documents.

## Compliance
- Comply / Partial / Not comply are claims. Each needs a source:
  a product document, a partner letter or a clause.
- Never mark Comply to be safe. Use [TO CONFIRM: ...] instead.

## Partners and responsibilities
- Name who delivers each part: [Company], a named partner, or the client.
- Never present a partner's product, reference or certification as our own.
- Partner pricing and terms stay internal.

## Figures
- Every quantity, duration, headcount and SLA traces to the RFP or a
  partner document.
- Recount totals with code. Never total from memory.
```

<p class="callout"><strong>Tip:</strong> Keep the instructions identical across projects. When something needs to change, change it in one live bid first, see whether it helps, then roll it out to the rest.</p>

## RFP Deep Dive {#rfp-deep-dive}

**What it does:** explains a new tender pack in one read. After reading the output, the bid team should understand what the client wants and why, what system they expect, how it will be scored and what is unclear, without reading the pack themselves.

**When to use it:** the day a tender, RFI or RFQ arrives, before anyone starts drafting.

**How to run it:** upload the whole pack to the tender’s project, open a new chat and type:

```text
/rfp-deep-dive
Read every file in this project, including every tab of the
spreadsheets and any addenda.
```

### What you get

The reply comes in a fixed order, so the most useful part is always at the top:

- **A. Brief:** five lines. What this is, what they want, the hard deadlines, what will decide it, and the single most urgent action.
- **B. At a glance:** one table of dates, submission rules, bonds, validity and evaluation method.
- **C. Why this exists:** the client’s problem, what success looks like and their unstated priorities, each tied to evidence.
- **D. Where the marks are:** pass/fail criteria, weights, and a table mapping each part of the response to the score it feeds.
- **E. The expected system:** a plain-language story of how it works, a table of layers, and a text diagram you can paste anywhere.
- **F. Gaps, conflicts and risks:** one list of everything the pack doesn’t say, plus clarification questions ready to send.
- **G. For the bid team:** a submission checklist in the pack’s exact words, and sections 1 to 3 of the Opportunity Brief.

### Why it works the way it does

- **It builds an evidence ledger first.** While reading, it keeps a private list of every fact it may cite, with file, exact location and verbatim text. Every reference in the reply must come from that list.
- **It explains instead of transcribing.** A section-by-section summary of an RFP is no faster to read than the RFP. The skill connects facts and says what each one means for the bid.
- **It says each fact once.** Dates live in one table. Everything else refers back to it.
- **It checks absolutes.** Before writing “only”, “fixed” or “not allowed”, it searches the whole pack for counter-evidence, especially the response template.
- **It adjusts to the tender type.** An RFI gets a short system section and more on eligibility and scoring. A full RFP gets the full system analysis.

<p class="callout"><strong>What went wrong first:</strong> my first version cited the wrong question numbers and a wrong spreadsheet row. It was counting rows instead of reading the labels printed in the sheet. Now it reads spreadsheets with code and cites the printed row label, never the row index.</p>

<details class="skill-file" markdown="1">
<summary markdown="span">Show the full SKILL.md: rfp-deep-dive (about 1,550 words)</summary>

```markdown
{% include toolkit/rfp-deep-dive/SKILL.md %}
```

</details>

<p class="download"><a class="btn btn--secondary btn--sm" href="{{ '/assets/downloads/toolkit/rfp-deep-dive.zip' | relative_url }}" download>Download rfp-deep-dive.zip</a></p>

### The visual version {#rfp-deep-dive-visual}

Same analysis, plus section H: the solution’s workflows drawn as diagrams inside the chat. I use it for full RFPs, when the team needs to see how a request moves through the system or how data gets migrated.

- Two core diagrams for a full RFP: the **runtime workflow** (how a user request moves end to end) and the **data ingestion or migration workflow**.
- Delivery and support workflows only where the pack defines them clearly.
- At most seven boxes per diagram. Every box traces to the evidence ledger; inferred steps are marked with `*`.
- One colour key across all diagrams: grey for users, purple for the proposed platform, teal for the client’s existing systems, amber for optional paths.

It replaces the standard version, so switch on one or the other, not both. The diagrams rely on Claude’s inline visuals in the chat. If they aren’t available, the skill skips section H and the text diagram still covers the architecture.

<details class="skill-file" markdown="1">
<summary markdown="span">Show the full SKILL.md: rfp-deep-dive-visual (about 1,830 words)</summary>

```markdown
{% include toolkit/rfp-deep-dive-visual/SKILL.md %}
```

</details>

<p class="download"><a class="btn btn--secondary btn--sm" href="{{ '/assets/downloads/toolkit/rfp-deep-dive-visual.zip' | relative_url }}" download>Download rfp-deep-dive-visual.zip</a></p>

## Partner Fit Review {#partner-fit-review}

**What it does:** compares a partner’s or vendor’s material against the tender and explains, in plain language, what they really offer, where they fit and what’s missing.

**When to use it:** when a partner sends a compliance mapping, a proposal, a datasheet or meeting notes, and before you commit to them.

**How to run it:** add the partner’s files to the tender project, open a new chat and type:

```text
/partner-fit-review
Partner material: [file names]. Review it against the RFP and addenda
in this project.
```

### What you get

1. The bottom line in one paragraph.
2. Who the partner is, from one to three cited web sources.
3. A short timeline of what has been exchanged so far.
4. **Their numbers next to what their own sheet shows.** If they claim 92% fit, the skill recomputes it from their sheet: totals that don’t add up, lines counted twice, “out of the box” lines that still need customisation.
5. Fit against the RFP: scope covered, partly covered or skipped; the required technology stack line by line; the effect on each scoring criterion.
6. Where they help, where they conflict, what’s missing, and the risks.
7. A recommended position: prime platform, functional accelerator, reference partner, or not a fit. Plus the condition that would change it.
8. Up to seven questions for the partner, most decisive first, and talking points for the call.
9. A confidentiality note: what has been shared with them, whether an NDA is needed, and a reminder that their figures stay out of the client response.

### Why it works the way it does

- **It describes, it doesn’t accuse.** The aim is to understand the partner, not to win an argument with them. Findings are factual and side by side: what they say, and what the check shows.
- **Every finding has two references:** the RFP clause and the partner’s own line (sheet, row or ID).
- **No spreadsheet unless you ask.** The output is an explanation you can read before a call.

<details class="skill-file" markdown="1">
<summary markdown="span">Show the full SKILL.md: partner-fit-review (about 900 words)</summary>

```markdown
{% include toolkit/partner-fit-review/SKILL.md %}
```

</details>

<p class="download"><a class="btn btn--secondary btn--sm" href="{{ '/assets/downloads/toolkit/partner-fit-review.zip' | relative_url }}" download>Download partner-fit-review.zip</a></p>

## Proposal Verification Gate {#verification-gate}

**What it does:** an independent audit of a finished deliverable before submission. It traces every factual claim and every clause number to a source and returns PASS or FAIL.

**When to use it:** on every proposal, compliance matrix, bill of quantities or presentation, before it leaves the building.

**How to run it:** open a **fresh chat** in the tender project, not the chat that drafted the document. Type:

```text
/proposal-verification-gate
Deliverable: [file name]
```

### What you get

- **A verdict and counts:** traced, not found, contradicted, invalid clauses, unaddressed requirements and remaining tags.
- **Critical findings first:** contradictions, clause numbers that don’t exist, and mandatory requirements the deliverable doesn’t answer.
- **A claim register:** every checkable claim, where it sits in the deliverable, its source, and a status of TRACED, NOT FOUND or CONTRADICTED.
- **A clause check:** every cited clause, whether it exists, and what it actually says.
- **A closing line to record** in section 7 of the Opportunity Brief.

### Why it works the way it does

- **It runs in a fresh chat.** A skill can’t vouch for itself. The chat that drafted the proposal “remembers” things that were never in a file. A fresh chat only has the files.
- **It reports and never fixes.** If the gate rewrote the document, nobody would know what it changed. Fixing is a separate step, done by a person or a drafting chat.
- **Familiar isn’t traced.** A product feature that “everyone knows” is NOT FOUND unless a vendor document in the project says it.
- **It refuses partial inputs.** Without the deliverable and the RFP, it stops and asks.

<p class="callout"><strong>Tip:</strong> A FAIL is the gate doing its job. Fix the findings in the drafting chat, then run the gate again in another fresh chat.</p>

<details class="skill-file" markdown="1">
<summary markdown="span">Show the full SKILL.md: proposal-verification-gate (about 620 words)</summary>

```markdown
{% include toolkit/proposal-verification-gate/SKILL.md %}
```

</details>

<p class="download"><a class="btn btn--secondary btn--sm" href="{{ '/assets/downloads/toolkit/proposal-verification-gate.zip' | relative_url }}" download>Download proposal-verification-gate.zip</a></p>

## Presentation Speaker Guide {#speaker-guide}

**What it does:** turns a tender presentation deck, plus the submitted proposal and the RFP, into a study guide. A presenter who isn’t technical can then explain the solution clearly, stay inside what was submitted, and know when to hand a question over.

**When to use it:** when the client invites you to a clarification session or technical presentation after submission.

**How to run it:** add the deck (.pptx), the invitation letter and the submitted proposal to the project, open a new chat and type:

```text
/presentation-speaker-guide
Deck: [file name]. Presenter: [name]. Session date: [date].
```

### What you get

A document with:

- **One picture for the whole system:** a single everyday analogy (an airport, a library, a hospital) mapped to each part of the solution.
- **Notes for every slide,** grouped by the client’s agenda with timings: the slide image, what it means in plain words, what to say, a fallback line, and likely questions with safe answers.
- **Guardrails:** anything on a slide that isn’t in the proposal is flagged “don’t read this out”, with the line to say instead.
- **Holding answers** to the predictable hard questions: what’s in or out of the price, support, timeline, licences, partner risk.
- **Money boundaries** from the commercial proposal, and **safe phrases** for handing a question to the right expert.
- **A two-hour study plan** ending with a timed full run.

### Why it works the way it does

A clarification session isn’t a sales pitch. The client has read the proposal and is testing whether the team understands what it submitted. So every line in the guide traces to the proposal, the tender or the addenda, and nothing new is promised.

<details class="skill-file" markdown="1">
<summary markdown="span">Show the full SKILL.md: presentation-speaker-guide (about 1,320 words)</summary>

```markdown
{% include toolkit/presentation-speaker-guide/SKILL.md %}
```

</details>

<p class="download"><a class="btn btn--secondary btn--sm" href="{{ '/assets/downloads/toolkit/presentation-speaker-guide.zip' | relative_url }}" download>Download presentation-speaker-guide.zip</a></p>

## Prompts I use around the skills {#prompts}

The skills cover the big, repeatable jobs. The drafting in between happens in normal chats inside the tender project. These are the prompts I reach for most. They all lean on the project instructions, so they stay short.

### Turn the clarification questions into an email

```text
Turn the "Questions to send" list from the deep dive into an email to
the client's clarification contact named in the RFP. Keep each clause
reference. Do not add new questions. Formal, short.
```

### Draft a compliance matrix

```text
Draft the compliance matrix for [section or annex]. One row per
requirement, numbered exactly as the RFP numbers it.
Columns: Ref | Requirement (RFP wording) | Compliance | Response | Source.
Compliance is Comply, Partial, Not comply or [TO CONFIRM: ...].
Mark Comply only where a file in this project supports it, and name
that file and page in Source.
```

### Draft a technical section

```text
Draft section [number and title] of the technical proposal.
Answer the requirements in [RFP clauses] in the RFP's order and wording.
Use only the RFP, the Opportunity Brief and the partner documents in this
project. Name who delivers each part. Tag anything you cannot trace.
Show me an outline first and wait for my OK.
```

### Ask a partner the right questions

```text
Draft an email to [partner contact] with the top questions from the
partner fit review. Polite and short. Do not share tender details beyond
what has already been shared with them.
```

### Write the executive summary last

```text
Write a one-page executive summary from the approved sections in this
project. No claim that is not already in those sections. List the
sections you drew on at the end.
```

### End every working chat

```text
handover
```

Paste the result into the Opportunity Brief, and the next chat starts where this one stopped.

### Before submission

```text
final check
```

Then open a fresh chat and run the [Proposal Verification Gate](#verification-gate).

## Make it yours {#make-it-yours}

The skills are plain text. Change them to fit how your team works.

- **Add your local rules.** Many markets have their own requirements, such as local-content scores, national security standards or a single sign-on the government expects. Add them to the At a glance table in the deep dive and to your Drafting Standards.
- **Rename the tags** if your team already uses different ones. Keep them in square brackets, so they’re easy to search for.
- **Change the source priority** if your tenders work differently, for example where a clarification log overrides addenda.
- **Keep one skill per job.** A skill with one clear job is easier to test and easier to trust.
- **Test every change on a real document,** and check the output against the source by hand at least once.

## What I learned {#what-i-learned}

- **Test on a real document.** My first version looked right and cited the wrong question numbers. You only see that by checking the output against the file.
- **A skill can’t vouch for itself.** The independent check, in a fresh chat, is the control.
- **One chat per deliverable.** Long mixed chats are where invented facts creep in.
- **Keep the instructions short and identical** across projects. Put the detail in a standards file.
- **Pilot a change on one live bid** before rolling it out to the rest.
- **Plan before you prompt.** When I gave Claude a vague request and no structure, the proposal drafts were a mess. The tools are mostly structure.

## Limits {#limits}

Be honest about what this does and doesn’t do.

- **It reduces errors; it doesn’t remove them.** Claude can still misread a scanned page or miss a requirement. A person reads the final document and signs it off.
- **It is only as good as the files.** If an addendum isn’t in the project, every tool will work from the old version.
- **It doesn’t make bid decisions.** Go or no-go, pricing and partner choice stay with people.
- **It doesn’t replace confidentiality rules.** Follow your organisation’s AI policy and the client’s terms on where tender documents may go.

## Questions {#faq}

<div class="faq" markdown="1">
<details markdown="1">
<summary markdown="span">Do I need every skill?</summary>

No. Each one stands on its own. If you only take one, take the Proposal Verification Gate. It catches the mistakes that cost the most.
</details>

<details markdown="1">
<summary markdown="span">Does it work with Arabic or bilingual tenders?</summary>

Yes. The skills explain in English, keep key Arabic terms with an English gloss, say which language governs, and flag differences between the two versions.
</details>

<details markdown="1">
<summary markdown="span">Why are the deep dive and partner review chat-only?</summary>

They are for understanding, not for filing. A reply is quicker to read and question than a document. If you want a file afterwards, ask for one in a new message.
</details>

<details markdown="1">
<summary markdown="span">Can I use the skills without a project?</summary>

Yes, but you lose the brief and the shared standards, and the skills have fewer sources to check against. For a real bid, use a project.
</details>

<details markdown="1">
<summary markdown="span">Can I use this with other AI tools?</summary>

The skill files are plain Markdown, so the rules carry over. The install steps and some features, such as the inline diagrams, are specific to Claude.
</details>
</div>

## What’s next {#whats-next}

This guide grows with the toolkit. New skills and changes will be added here as I build and test them.

Questions or ideas? [Email me](mailto:a.omairi75@gmail.com).
