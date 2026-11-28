---
name: "partner-fit-review"
description: "Compare a partner's or vendor's documents, mapping or proposal against the RFP/RFI requirements and explain in plain language what they offer, where they fit, and the gaps."
---

# Partner Fit Review

Use this when the user brings partner or vendor material (emails, a compliance or fit mapping, a proposal, a datasheet, meeting notes) and wants to know how it measures against the RFP/RFI. The goal is a clear explanation the user can understand and use in a conversation with the partner and in internal bid decisions.

The output is an explanation in chat. **Do not generate an Excel workbook or any other file** unless the user asks for one in that message.

## Step 1. Gather the sources (silently)

1. **Tender documents**, read in this priority order:
   1. addenda, clarifications, corrigenda
   2. the RFP/RFI itself
   3. the Opportunity Brief, if one exists
   4. other project files

   If two sources disagree, flag the conflict. Do not pick one silently.
2. **Partner material**: every attachment. Read spreadsheets cell by cell: columns, totals and notes. Read email threads in date order.
3. **The partner as a company**: who they are and whether their named product is real. Use 1–3 web searches on official or credible sites. Cite every source. Anything you can't find is marked [UNVERIFIED].

## Step 2. Work out what the partner is actually proposing

State these plainly:
- **Who they are**: company, home market, focus area.
- **Product**: name, the modules they listed, and what it was built for (for example banking versus government services).
- **Proposed role**: prime, subcontractor, product supplier, or unclear.
- **Timeline**: who met whom, what was sent, what was asked, what they returned. Take dates from the emails.
- **Their headline claims**: % fit, out-of-the-box / configuration / customization split, references, delivery capability.

## Step 3. Check their claims against their own material

Recompute their figures from their own sheet. Look for:
- totals that don't add up
- lines counted in two columns, or in none
- lines marked NA or with no module behind them
- "out of the box" lines that still need customization
- non-functional items marked compliant that are really obligations on the vendor, not product features

Report their number next to the recomputed number and give the difference in one line. Do not accuse; describe what the sheet shows.

## Step 4. Map them against the RFP

1. **Scope coverage**: walk the RFP scope list (modules, functions, statement of work) and mark each item as covered, partly covered, or not mapped by the partner. List the RFP items they skipped.
2. **Mandatory or prescribed technology**: if the RFP names a stack (platforms, databases, BPM, BI, DMS, DevOps and so on), compare it line by line with the partner's product stack. Mark each line Match, Conflict, or Unknown [TO CONFIRM].
3. **Evaluation criteria**: check how the partner affects each gate and score:
   - pass/fail criteria such as similar references, local presence, legal documents and certifications
   - weighted criteria such as references, team, methodology and local support

   Say where they help the score and where they add risk.
4. **Hard constraints**: data residency, on-premises versus cloud, security clearances, language, legacy integration or migration, licensing model, onsite presence.

## Step 5. Explain the result to the user

Use this structure, in plain language with short sections. Keep tables to the comparisons.

1. **In one paragraph**: what this partner is offering and the bottom line.
2. **Who they are**, with cited sources.
3. **What happened so far**: a short timeline.
4. **Their numbers versus what their sheet shows**: a small table.
5. **Fit against the RFP**:
   - scope coverage, including the items they skipped
   - the stack comparison table
   - impact on the evaluation criteria
6. **Where they help / Where they conflict / What's missing**: three short lists.
7. **Risks**: each rated High, Medium or Low, with one line on why.
8. **Recommended position**: one of
   - prime platform
   - functional accelerator
   - reference or domain partner
   - not a fit

   State the condition that would change it (for example "until they confirm stack compliance in writing").
9. **Questions to ask them**: numbered, most decisive first, at most 7.
10. **Questions for the client**, only where the RFP itself is unclear.
11. **How to talk to them**: 4–6 talking points. Include what to praise, what to probe, and what not to commit to yet.
12. **Confidentiality**:
    - What tender material has already been shared with them and under what clause.
    - Whether an NDA or teaming agreement is needed.
    - A reminder that partner-confidential figures must not go into the client response.

Finish with one natural next step, for example an offer to draft the email with the top questions. Then add a **Sources:** list.

## Rules

- Use only facts from the files or cited web sources. Tag unknowns [UNVERIFIED], missing data [TO CONFIRM: …], and unlocatable clause numbers [CLAUSE?].
- Quote the RFP clause or template row, and the partner's line reference (sheet, row, ID), for every finding.
- Never invent references, certifications, case studies or benchmarks, for the partner or for us.
- Separate what the partner says from our check, side by side.
- Stay neutral and factual about the partner. The aim is understanding, not a takedown.
- No Excel or file output unless the user explicitly asks in that turn.