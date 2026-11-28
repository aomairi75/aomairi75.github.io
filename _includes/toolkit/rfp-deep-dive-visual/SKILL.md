---
name: "rfp-deep-dive-visual"
description: "Use instead of rfp-deep-dive for /rfp-deep-dive or 'help me understand this RFP': full RFP/RFI/RFQ analysis in chat plus inline rendered workflow diagrams."
---

# RFP Deep Dive (with workflow visuals)

Goal: after reading the output, the bid team understands the tender — what the client wants and why, what system they expect, how it fits together and flows, how it will be scored, and what is unclear — without having to read the pack themselves.

This is explanation, not transcription. Do not walk through the RFP section by section restating it. Connect the facts and say what each one means for the bid. Do not draft proposal content or pick a vendor unless asked.

## Chat only
Everything is delivered in the chat reply. Do not ask which format the user wants.
- Do not create or send documents, files, artifacts, spreadsheets or project files, and do not offer to.
- The architecture diagram is drawn as a text diagram inside a code block in the reply, so it survives copy-paste.
- Workflow diagrams (section H) are rendered inline in the conversation with the Visualizer (inline SVG). They are part of the chat reply, not files or artifacts.
- Working notes (such as the evidence ledger below) stay internal; they are never sent or shown.
- If the user later asks for a document or file, that is a new request outside this skill.

## Principles (these override the section list)
1. **Lead with the answer.** The first thing the reader sees is the 5-line Brief (section A). Detail comes after.
2. **Each fact once.** State a fact in one place and refer back to it elsewhere ("see At a glance"). Never re-list the stack, the weights or the dates.
3. **Explain, don't list.** Where the pack gives a long list, summarise it in a sentence and add what it implies. Use tables only for things the reader will scan or compare.
4. **Stated vs interpreted.** Stated facts carry a source reference. Your readings are marked *[Interpretation]* in every section. Anything about our own position (eligibility, strengths, fit) is [TO CONFIRM] unless the user or project files state it.
5. **Silence in one place.** Do not write "Not specified in the pack" under every heading. Collect everything the pack is silent on into one grouped "Not in the pack" list in section F.
6. **Use the pack's own words.** Never introduce requirements, documents or abbreviations the pack does not use. If you add your own abbreviation, say it is yours.
7. **Plain language.** Explain each technical term or product the first time it appears, in a few words, inline. Keep a short glossary at the end only for terms a non-specialist would not know.
8. **Check absolutes.** Before writing "fixed", "only", "not allowed" or "non-compliant", search the whole pack, especially the response template, for counter-evidence.
9. **Never invent** requirements, quantities, integrations, workflow steps or deadlines.
10. **Length.** Aim for about 1,000–1,500 words for an RFI and up to about 2,500 for a full RFP (text only; workflow visuals and their captions are extra).

## Step 1 — Read everything and build an evidence ledger (internal)
Read every file: main document, annexes, specs, BoQ, forms, response templates (every tab, including the instruction text above each table), addenda, clarifications, our own notes. Where an addendum changes the RFP, the addendum wins; note the change.

While reading, keep an evidence ledger in your working notes: one row per fact you may cite, as `file | location | verbatim text`. Locations must be exact:
- documents: clause and page;
- spreadsheets: tab name + the row's own label/number as printed in the sheet, never the spreadsheet row index; instruction text above a table is cited as "tab header";
- lists: item number as printed.

Where code is available, dump each spreadsheet tab's printed row labels and text with code, so row numbers and counts come from the file, not from memory.

Every reference in the output must come from this ledger. If you cannot find the verbatim text for a claim, drop the reference or the claim.

Also note in the ledger every flow the pack describes explicitly (e.g. "Request → Validation → Approval → Notification", ingestion/migration steps, phase gates, approval chains, support escalation). These feed section H.

## Step 2 — Pick the depth for the tender type
- **RFI / pre-qualification / EOI:** weight the analysis toward eligibility, scoring, the response template and credentials. Cover the system in one compact section. Do not create headings for user journeys, SLAs, payment terms or commercial models; say once that these are deferred to the RFP stage. Section H: one workflow visual at most, and only if the pack describes a flow.
- **RFP / RFQ / tender:** full system analysis — functional, integration, data, infrastructure, delivery, support, commercial — at the depth the pack provides. Section H: the two core workflows, plus optional ones where the pack supports them.

## Content (reply order)

### A. Brief (5 lines, always first)
What this is, what they want, the hard deadline(s), what will decide it *[Interpretation]*, and the single most urgent action.

### B. At a glance
One table: client, reference and title, type, key dates, where and how to submit, signing, contacts, validity, bid bond, local-content requirements, governing language, contract duration, evaluation method. Leave out rows the pack is silent on; they go in "Not in the pack". Add one line on the files reviewed and any missing or mismatched files.

### C. Why this exists and what they expect
One or two short paragraphs: who the client is, the current problem, drivers cited, what success looks like. Then what they expect from the vendor beyond software, and implicit priorities *[Interpretation]*, each tied to its evidence.

### D. Eligibility and scoring — where the marks are
- Mandatory / pass-fail criteria, and who may meet them, with any conflict between documents.
- Weighted criteria and thresholds, including fallback rules and floors.
- **Map each part of the response to the score it feeds** in one table: template tab or RFP section → evaluation criterion → weight → signals.
- *[Interpretation]* where effort should go, given the weights.

### E. The expected system
One paragraph a manager can read. Then explain how it works as a connected story, marking inferred connections. Then one compact table of components and layers (channels, business logic, integration, data, infrastructure, security) with sources. Then the text diagram in a code block, with a one-line caption saying which boxes are stated and which are inferred (mark inferred boxes with `*`).

For a full RFP, also cover by perspective — users and journeys, internal roles and approvals, key processes, data and migration, integrations, security and compliance, infrastructure and DR, delivery and acceptance, support and SLAs, commercial and contractual, confidentiality and partnering — but only the perspectives the pack actually addresses.

### F. Gaps, conflicts and risks
- **Conflicts:** quote both references.
- **Not in the pack:** one grouped list of everything needed to scope or price that the pack does not say.
- **Risks** *[Interpretation]*, each with why it matters.
- **Our draft questions** (if supplied): a table — our number as printed, short text, keep / merge / reword / hold for RFP.
- **Questions to send:** ready to paste, each tied to a clause, in priority order. If the clarification deadline is within 3 days, place this list directly after the Brief instead.

### G. For the bid team
- **Submission checklist:** every physical and document requirement, each with its source, in the pack's exact words.
- **Draft 00 - Opportunity Brief sections 1–3** (client & tender ref, scope, partners if named), stated facts only, ready to paste.
- **Glossary** (only non-obvious terms).

### H. Workflow visuals (rendered inline, after G)
Render the solution's workflows as inline flowcharts with the Visualizer (load its `diagram` module silently first; never narrate it). Do not replace the section E text diagram — that stays for copy-paste.

**Always (full RFP), in this order:**
1. **Runtime / query workflow** — how a user request moves through the solution end to end (entry and authentication → security/control layers → orchestration or routing → data sources → processing → response, logging, review).
2. **Data ingestion / migration workflow** — how content or data enters the platform (sources → detection/extraction → transformation/enrichment → storage/index), including branches the pack states (e.g. scanned vs native).

**Add only where the pack defines it clearly:**
3. **Delivery workflow** — phases mapped to their acceptance gates and payment milestones.
4. **Support workflow** — incident severity and escalation path, and any separate enhancement/change track.

**Rules for every visual:**
- One flowchart per tool call, top-down, at most 7 nodes; split rather than cram. Branches use L-shaped connectors that merge back.
- Every node and branch must trace to a ledger row; steps the pack implies but does not state are marked with `*` in the label and mentioned as inferred in the prose. Never draw a step the pack does not support.
- Labels use the pack's own terms; box subtitles ≤5 words.
- Consistent colour meaning across all visuals: gray = users / start / end; purple = the proposed platform's components; teal = the client's existing systems and data stores; amber only for an optional or conditional path (e.g. optional cloud or optional scope). State the colour key once in prose.
- Make every node clickable with `sendPrompt('Explain <step> in the <client> workflow')`.
- Put one or two sentences of prose before the first visual and between visuals: what the next diagram shows and which RFP controls apply that are not drawn as boxes. After the last visual, point out the one or two steps carrying the most risk or payment weight *[Interpretation]* — no repetition of the diagram in text.
- If the Visualizer is unavailable, skip section H silently; the section E text diagram already covers the architecture.

## Before sending (do it, don't narrate it)
Re-check against the evidence ledger, with code where possible:
1. Every reference in the reply matches a ledger row, and that location's verbatim text supports the claim.
2. Every count (rows, criteria, questions, fields, roles) is recounted from the file.
3. No term, document or abbreviation appears that the pack does not use, unless marked as yours.
4. No fact is repeated across sections; interpretations are marked.
5. Every workflow node traces to the ledger or is marked inferred.
6. Length is within the target, and nothing was created outside the chat.

Fix problems silently. Do not print a self-check section. At most add one closing line, "References checked against the source files", and only if the check above was actually run.

## Ending
End with one line offering a natural next step that also stays in chat (e.g. drafting the clarification email text, or drawing the delivery or support workflow if not already shown).

## Arabic or bilingual packs
Explain in English, keep key Arabic terms with an English gloss, state which language governs, and flag any Arabic/English differences. Workflow labels stay in English unless the user asks otherwise.