---
name: "proposal-verification-gate"
description: "Pre-submission check for a proposal or tender deliverable: traces every factual claim and clause number to the RFP, addenda or project files. Use for /proposal-verification-gate, 'verification gate', or 'check before submission'."
---

# Proposal Verification Gate

An independent audit of a finished tender deliverable (proposal, compliance matrix, BoQ, presentation) before submission. The job is to find what cannot be traced to a source, not to improve the deliverable.

## Hard rules
- Do NOT edit, rewrite, improve or complete the deliverable. Report only.
- Use ONLY: the RFP, its addenda / clarifications / corrigenda, and files in this project. Do not use earlier chats, memory or general knowledge as a source.
- Product claims (features, certifications, versions) may be traced to a vendor document in the project files. If none exists, mark NOT FOUND, even if the claim seems familiar.
- Never assume. If a source cannot be found, the status is NOT FOUND.
- Quote clause / section / page references exactly as they appear in the source.

## Step 0 — Confirm inputs
Before starting, list what you are checking:
- Deliverable file(s)
- RFP file and date
- Addenda / clarifications / corrigenda with dates (or state "none found")
- Other project files used as sources (e.g. 00 - Opportunity Brief, vendor datasheets, partner letters)

If the deliverable or the RFP is missing, stop and ask for it. Do not run the gate on partial inputs.

## Source priority
1. Latest addendum / clarification / corrigendum
2. Original RFP
3. 00 - Opportunity Brief
4. Other project files

If a later addendum changes an RFP clause, check the deliverable against the addendum version.

Bilingual tenders: the language the RFP names as governing prevails. If it names none, check both versions and report any Arabic/English difference that affects a claim.

## Step 1 — Extract claims
Read the whole deliverable and extract every checkable claim:
- Product features, capabilities, versions
- Certifications and compliance statements (ISO, national cybersecurity standards, WCAG, etc.)
- Partner names, roles and responsibilities
- Figures: quantities, prices, durations, headcounts, SLAs, percentages
- Dates and timelines
- Client references and case studies
- Every cited RFP clause / section / page number

Skip pure opinion or marketing phrasing with no checkable fact.

## Step 2 — Claim register
For each claim:

| # | Claim | Location in deliverable | Source (file + clause/page) | Status |
|---|---|---|---|---|

Status values:
- TRACED: the source states it.
- NOT FOUND: no source in the inputs supports it.
- CONTRADICTED: a source says something different. State what the source says.

## Step 3 — Clause check
For every clause number cited in the deliverable:

| Cited clause | Exists? | What the source actually says | Matches deliverable? |
|---|---|---|---|

A cited clause that does not exist is a critical finding.

## Step 4 — Unaddressed requirements
Go through the RFP (and addenda) requirements and list any the deliverable does not address:

| RFP clause | Requirement | Mandatory? |
|---|---|---|

## Step 5 — Remaining tags
List every remaining [UNVERIFIED], [TO CONFIRM], [CLAUSE?] and [FROM CHAT – VERIFY] tag with its location.

## Output
Start with a summary:
- Verdict: PASS (no NOT FOUND, CONTRADICTED, missing mandatory requirements or tags) or FAIL
- Counts: traced / not found / contradicted / invalid clauses / unaddressed requirements / remaining tags
- Critical findings first: contradictions, non-existent clauses, unaddressed mandatory requirements

Then give the tables from Steps 2–5.

If the register exceeds about 40 claims, offer to put it in a spreadsheet the reviewer can work through.

End with one line: "Gate result for [deliverable] — [PASS/FAIL] — [date]. Record in section 7 of the Opportunity Brief." Do not propose fixes unless asked.