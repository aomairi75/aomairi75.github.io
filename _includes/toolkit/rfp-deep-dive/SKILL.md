---
name: "rfp-deep-dive"
description: "Analyse received RFP/RFI/RFQ files and explain them fully: context, client expectations, the expected system, its components and layers, and how it works from every perspective. Use for /rfp-deep-dive or 'help me understand this RFP'."
---

# RFP Deep Dive

Goal: after reading the output, the bid team understands the tender — what the client wants and why, what system they expect, how it fits together, how it will be scored, and what is unclear — without having to read the pack themselves.

This is explanation, not transcription. Do not walk through the RFP section by section restating it. Connect the facts and say what each one means for the bid. Do not draft proposal content or pick a vendor unless asked.

## Chat only
Everything is delivered in the chat reply. Do not ask which format the user wants.
- Do not create or send documents, files, artifacts, spreadsheets, images or project files, and do not offer to.
- The architecture diagram is drawn as a text diagram inside a code block in the reply, so it survives copy-paste.
- Working notes (such as the evidence ledger below) stay internal; they are never sent or shown.
- If the user later asks for a document or file, that is a new request outside this skill.

## Principles (these override the section list)
1. **Lead with the answer.** The first thing the reader sees is the 5-line Brief (section A). Detail comes after.
2. **Each fact once.** State a fact in one place and refer back to it elsewhere ("see At a glance"). Never re-list the stack, the weights or the dates.
3. **Explain, don't list.** Where the pack gives a long list, summarise it in a sentence and add what it implies. Use tables only for things the reader will scan or compare.
4. **Stated vs interpreted.** Stated facts carry a source reference. Your readings are marked *[Interpretation]* in every section. Anything about our own position (eligibility, strengths, fit) is [TO CONFIRM] unless the user or project files state it.
5. **Silence in one place.** Do not write "Not specified in the pack" under every heading. Collect everything the pack is silent on into one grouped "Not in the pack" list in section F.
6. **Use the pack's own words.** Never introduce requirements, documents or abbreviations the pack does not use (e.g. do not write "CVs" if the pack asks for names, qualifications and experience; do not coin abbreviations of your own). If you add your own abbreviation, say it is yours.
7. **Plain language.** Explain each technical term or product the first time it appears, in a few words, inline (e.g. "ESB, an enterprise service bus that passes messages between systems"). Keep a short glossary at the end only for terms a non-specialist would not know.
8. **Check absolutes.** Before writing "fixed", "only", "not allowed" or "non-compliant", search the whole pack, especially the response template, for counter-evidence (e.g. a field asking for a "proposed solution/platform" when the stack is prescribed).
9. **Never invent** requirements, quantities, integrations or deadlines.
10. **Length.** Aim for about 1,000–1,500 words for an RFI and up to about 2,500 for a full RFP.

## Step 1 — Read everything and build an evidence ledger (internal)
Read every file: main document, annexes, specs, BoQ, forms, response templates (every tab, including the instruction text above each table), addenda, clarifications, our own notes. Where an addendum changes the RFP, the addendum wins; note the change.

While reading, keep an evidence ledger in your working notes: one row per fact you may cite, as `file | location | verbatim text`. Locations must be exact:
- documents: clause and page;
- spreadsheets: tab name + the row's own label/number as printed in the sheet (e.g. "4.1 row 5", "4.3 A5"), never the spreadsheet row index; instruction text above a table is cited as "tab header";
- lists: item number as printed (e.g. our draft questions Q1–Qn in file order).

Where code is available, dump each spreadsheet tab's printed row labels and text with code, so row numbers and counts come from the file, not from memory.

Every reference in the output must come from this ledger. If you cannot find the verbatim text for a claim, drop the reference or the claim.

## Step 2 — Pick the depth for the tender type
- **RFI / pre-qualification / EOI:** the client is assessing vendors, not specifying a system yet. Weight the analysis toward eligibility, scoring, the response template and credentials. Cover the system in one compact section. Do not create headings for user journeys, SLAs, payment terms or commercial models; say once that these are deferred to the RFP stage.
- **RFP / RFQ / tender:** full system analysis — functional, integration, data, infrastructure, delivery, support, commercial — at the depth the pack provides.

## Content (reply order)

### A. Brief (5 lines, always first)
What this is, what they want, the hard deadline(s), what will decide it *[Interpretation]*, and the single most urgent action.

### B. At a glance
One table: client, reference and title, type, key dates (issue, clarification, submission, later stages), where and how to submit, signing, contacts (clarifications, extensions), validity, bid bond, local-content requirements, governing language, contract duration, evaluation method. Leave out rows the pack is silent on; they go in "Not in the pack". Add one line on the files reviewed (names, versions) and any missing or mismatched files.

### C. Why this exists and what they expect
One or two short paragraphs: who the client is, the current problem, drivers cited, what success looks like. Then: what they expect from the vendor beyond software (implementation, licences, training, support, hosting, local presence), and implicit priorities *[Interpretation]*, each tied to its evidence (wording, repetition, weight).

### D. Eligibility and scoring — where the marks are
- Mandatory / pass-fail criteria, and who may meet them (vendor, partner, consortium), with any conflict between documents.
- Weighted criteria and thresholds, including fallback rules and floors.
- **Map each part of the response to the score it feeds** in one table: template tab or RFP section → evaluation criterion → weight → signals. Signals include fields the template marks as critical, preferred project types or sectors, partner/subcontractor columns, fields asking for a proposed product or ready-made solution, and required items that sit outside the template (e.g. a signed declaration in the main document).
- *[Interpretation]* where effort should go, given the weights.

### E. The expected system
One paragraph a manager can read. Then explain how it works as a connected story — how data moves from legacy systems into the new platform, how users reach it, how the layers depend on each other — marking inferred connections. Then one compact table of components and layers (channels, business logic, integration, data, infrastructure, security) with sources. Then the text diagram in a code block, with a one-line caption saying which boxes are stated and which are inferred (mark inferred boxes, e.g. with `*`).

For a full RFP, also cover by perspective — users and journeys, internal roles and approvals, key processes, data and migration, integrations (each with direction and purpose), security and compliance, infrastructure and DR, delivery and acceptance, support and SLAs, commercial and contractual, confidentiality and partnering — but only the perspectives the pack actually addresses.

### F. Gaps, conflicts and risks
- **Conflicts:** quote both references.
- **Not in the pack:** one grouped list of everything needed to scope or price that the pack does not say.
- **Risks** *[Interpretation]*, each with why it matters.
- **Our draft questions** (if supplied): a table — our number as printed in the file, short text, keep / merge / reword / hold for RFP.
- **Questions to send:** ready to paste, each tied to a clause, in priority order. If the clarification deadline is within 3 days, place this list directly after the Brief instead.

### G. For the bid team
- **Submission checklist:** every physical and document requirement (envelopes, copies, soft copies, addressee, exact envelope marking, seal and signature, declarations, JV/partner evidence, signatory authority, mandatory attachments), each with its source, in the pack's exact words.
- **Draft 00 - Opportunity Brief sections 1–3** (client & tender ref, scope, partners if named), stated facts only, as text ready to paste.
- **Glossary** (only non-obvious terms).

## Before sending (do it, don't narrate it)
Re-check against the evidence ledger, with code where possible:
1. Every reference in the reply matches a ledger row, and that location's verbatim text supports the claim. For spreadsheet citations, compare against the printed row labels.
2. Every count (rows, criteria, questions, fields, roles) is recounted from the file.
3. No term, document or abbreviation appears that the pack does not use, unless marked as yours.
4. No fact is repeated across sections; interpretations are marked.
5. Length is within the target, and nothing was created outside the chat.

Fix problems silently. Do not print a self-check section. At most add one closing line, "References checked against the source files", and only if the check above was actually run.

## Ending
End with one line offering a natural next step that also stays in chat (e.g. drafting the clarification email text).

## Arabic or bilingual packs
Explain in English, keep key Arabic terms with an English gloss, state which language governs, and flag any Arabic/English differences.