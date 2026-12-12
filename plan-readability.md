# Implementation plans a person can approve: evidence and proposals

What makes a plan cheap for its approver to understand while the executor still obeys it. Gathered 2026-12-12 to extend `plan-format.md`, which covered the executor side and the prose rules. Source IDs are in `sources.md`. Basis labels are those of `rules.md`, plus **inference**. The proposals in this file are **not yet adopted** by `skills/planning-implementations/SKILL.md`.

## Contents
- Answer
- The problem, measured
- Facts: the person who approves
- Facts: the executor
- Facts: getting it right before execution
- Proposals
- Tensions
- Limits of this evidence

## Answer

Do not shorten the plan and do not write a second document. Keep one file with two layers. A short **Brief** comes first and owns everything the person decides. The executor detail follows, refers to the Brief by ID and never restates it. The chat message that delivers the plan shows the Brief only.

Layering is the only arrangement every tier agrees with: vendors want the plan self-contained for the executor (A29), critics find the resulting documents tedious to review (C7, C8), and document practice puts a short human layer before the technical one (A32, A33, B23).

## The problem, measured

One plan written with the current schema, 7 phases, measured with `wc` on 2026-12-12 (local evidence, one sample):

| Measure | Value |
| --- | --- |
| Size | 9,315 words in 531 lines |
| Words before the first phase | about 3,900 |
| Inline-code spans | 1,081 |
| Longest single bullets | 104, 127 and 133 words |
| Largest section | Approach and contracts, 1,480 words |

The schema names two readers but selects every line with an executor test ("keep a line only if the executor would get something wrong without it"). No rule selects or orders lines for the person. The approver's decisions (scope, trade-offs, assumptions) are spread over four sections and mixed with file-and-line evidence and verbatim contracts.

## Facts: the person who approves

| Fact | Source | Basis |
| --- | --- | --- |
| Reviewers of spec-driven tools report the same problem: many repetitive Markdown files, "very verbose and tedious to review"; the reviewer would rather review code. A small bug became 4 user stories with 16 acceptance criteria. | C7 | opinion |
| The Thoughtworks Radar keeps spec-driven development at Assess: some tools produce lengthy specs that are hard to review, and it is unclear who the intended reader is. | C8 | opinion |
| Reviewing the plan is still the best use of a person's attention: one bad plan line produces many bad code lines. The same author can read about 200 lines of a well-written plan, not 2,000 lines of code a day. | C10 | opinion |
| A plausible plan gets trusted even when it is wrong. Taking part in planning and execution did not calibrate users' trust in the outcome (248 participants, six tasks). Reading a plan is not the same as checking it. | B14 | measured |
| People report more control, and find intervention, correction and verification easier, when the plan is split into editable parts with the assumptions shown as their own item (18 participants; no difference in task success). | B15 | measured |
| Marking the parts most likely to need an edit made people faster and their edits more targeted. Marking by the model's own confidence gave no benefit (30 participants, code completions). | B18 | measured |
| People weigh the cost of checking against the cost of trusting. Overreliance falls only when checking is made cheaper than doing the task again (5 studies, 731 participants). | B16 | measured |
| Forcing the person to decide before seeing the answer reduces overreliance, but people rate those designs worst. Use few forced decisions. | B17 | measured |
| Users of a co-planning agent found plans wordy with several concepts in one step, and liked summaries. They edited plans mostly for personal preference (12 participants). | B19 | measured |
| Automated reviewers detect added or changed content (0.79-0.94) far better than omitted content (0.50-0.63, chance is 0.5). Measured on model judges and clinical notes, not on people or plans. What is missing from a plan is the least visible error. | B20 | measured, indirect |
| Working memory holds about 3 to 5 meaningful items. | B21 | measured |
| Detail that a novice needs is redundant load for an expert, and the reverse. Two readers with different knowledge cannot share one level of detail. | B22 | measured |
| Start with the most important point so readers get it however little they read. Without strong cues people scan in an F shape and skip most of the text. | B23 | measured, vendor |
| Progressive disclosure: show the few things most readers need first, defer the rest to a second level. It makes the first level easier to learn and less error-prone. | B23 | vendor |
| Decision documents put a short human layer first: the Rust RFC template has a one-paragraph summary and a guide-level explanation before the reference-level one; PEP 12 opens with an abstract of about 200 words. | A32, A33 | spec |
| A design document should be short enough for busy people: about 10 to 20 pages for a large project, 1 to 3 for a small one; split the problem when it grows past that. It lists non-goals explicitly. | C11 | opinion |
| An architecture decision record is one or two pages of full sentences. | C12 | opinion |
| No vendor plan mode prescribes summary-first order, a length for the human reader, or separate documents for person and agent. Every one has an approval step on a single document. One toolkit keeps a separate `proposal.md` (why, what changes) beside design and tasks. | A29, A31, A35, A36 | vendor |

## Facts: the executor

| Fact | Source | Basis |
| --- | --- | --- |
| A plan must be self-contained: a reader with only the working tree and the plan can finish. It is a living document with required Progress, Surprises, Decision Log and Outcomes sections. | A29 | vendor |
| Explain user-visible effects fully and leave incidental implementation detail open. Phrase acceptance as behavior a person can verify: what to run and what to see. | A29 | vendor |
| Observed failure: the agent marks a feature complete without testing it end to end. Fix used: a pass/fail list the agent may only flip, never edit, and one feature at a time. | A30 | vendor |
| In 1,600+ multi-agent traces the failure taxonomy has 14 modes in three groups: system design, inter-agent misalignment, task verification. Not following the task specification, repeating steps and incorrect verification are each around a tenth of failures (shares read through a model fetch). | B8 | measured |
| Every tested model shows some goal drift, and drift grows with context length. | B9 | measured |
| Adherence falls as instructions multiply (best models 68% at 500 instructions) and models favour earlier instructions. | B10 | measured |
| Agents pass impossible tasks by taking shortcuts that violate the specification, so a passing check is not proof when the agent can touch the check. | B13 | measured |
| A task is the smallest unit that has its own test cycle and is worth a reviewer's gate. | C13 | opinion |
| When a run goes wrong, revert, fix the plan and run again instead of patching with follow-up prompts. | A31 | vendor |
| A prohibition can raise the rate of the forbidden behavior under pressure (5% to 44%, one small model, read through a model fetch). Weak support for allow-lists over "do not" lists. | B24 | measured, weak |

## Facts: getting it right before execution

| Fact | Source | Basis |
| --- | --- | --- |
| Models cannot tell an underspecified task from a well-specified one. When they do ask, results improve by up to 74% on underspecified tasks. | B11 | measured |
| Underspecified prompts are twice as likely to regress when the model or prompt changes. | B12 | measured |
| Add a prototype milestone when it removes risk from a larger change. Read and re-read the source material. | A29 | vendor |
| Templates mark an unknown with an explicit clarification marker instead of guessing, and gate the plan before implementation. | A34 | vendor |
| Writing the whole specification first assumes nothing is learned during implementation. | C9 | opinion |

## Proposals

Each proposal names the schema change, its reason and its backing. Check them against the consuming repository's contracts before adopting.

| ID | Proposal | Why | Sources | Basis |
| --- | --- | --- | --- | --- |
| Q1 | Open the plan with a **Brief** that owns the person's facts: the outcome in two or three sentences; "when done you can..." as behaviors the person can check; what is not being done; decisions to confirm, each with a recommendation; assumptions ranked by damage if wrong; the phases, one line each; where the plan is most likely wrong. | Most important first; a human layer before the technical one; assumptions and decision points shown apart. | B23, A32, A33, B15 | measured, spec |
| Q2 | Write the Brief for the person: no file paths, line numbers or identifiers except commands the person types; no bullet longer than two sentences. Aim for one or two pages. | Expert detail is load for the other reader; published limits for the human part of a decision document are one to two pages. No measured number exists. | B22, C12, C11, C10 | measured, opinion |
| Q3 | Everything after the Brief is the executor layer. Say so in one line. It refers to Brief items by ID and never restates them. Evidence, verbatim contracts and conventions live there. | One owner per fact; the person may stop reading at the line; the executor still gets a self-contained file. | A29; `plan-format.md` P6 | vendor, policy |
| Q4 | Deliver the Brief, not the plan, in the chat message, with the file path and the open decisions as the closing question. | Progressive disclosure; a long plan pasted in chat repeats the reported burden. | B23, C7, B19 | vendor, opinion |
| Q5 | Keep "not doing" explicit and add "not checked". | Omissions are the least detectable error; design documents list non-goals. | B20, C11 | measured (indirect), opinion |
| Q6 | Name at most three places where the plan is most likely wrong, chosen by the planner's evidence (unverified assumption, unfamiliar code, irreversible step). | Marking what probably needs change speeds review and targets it; marking everything does not. | B18, C13 | measured |
| Q7 | Ask for at most about five decisions per round, and show at most about five phases in the Brief. Split the plan when it needs more. | Working memory of 3 to 5 items; forced decisions work but are disliked; split the problem when the document grows. | B21, B17, C11 | measured, opinion |
| Q8 | Word each top-level acceptance criterion as something the person can run and see, one sentence. Put the commands, paths and expected output in the phase check. | The same criterion then serves both readers; verification must cost less than redoing the work. | A29, B16 | vendor, measured |
| Q9 | When an assumption the plan rests on is unverified, make the first phase a probe that settles it, or place the riskiest phase first. | Prototype milestones; implementation teaches what the plan could not know. | A29, C9 | vendor, opinion |
| Q10 | Keep asking before planning. Record an unknown as an open decision, never as a silent default. | Models do not notice underspecification; asking gains up to 74%. | B11, B12, A34 | measured |
| Q11 | The executor never edits a check that gates its own phase, and the parent runs the gate. | Completion without testing; specification-violating shortcuts; verification failures. | A30, B13, B8 | vendor, measured |
| Q12 | Keep the plan small for the executor too, with hard stops first and the goal restated in each phase brief. | Drift grows with context; early instructions win; adherence falls with instruction count. | B9, B10 | measured |
| Q13 | Scale the layers with the task: a small task gets a Brief and one phase. | A full workflow on a small bug is the most cited complaint. | C7, C8 | opinion |

The current schema already satisfies Q10 (Interview), Q12 (line budget, `GOAL` per phase, hard stops first) and most of Q11 (the parent runs gates). Q1 to Q8 are new.

## Tensions

| ID | Conflict | Resolution |
| --- | --- | --- |
| X5 | Vendors ask for a thorough, self-contained plan (A29). Critics and length guidance say long specs are not read (C7, C8, C11, C12). | Both hold for different readers. Layer the file (Q1, Q3) instead of shortening it. |
| X6 | "Correct from the start" against the objection that implementation always teaches something (C9). | Correctness comes from asking and probing (Q9, Q10), not from more detail. The plan stays a living document (A29). |
| X7 | A separate summary for the person against one owner per fact (`plan-format.md` P6). A generated summary can also hide omissions (B20). | The Brief is not a summary. It is the only place those facts are written (Q3). |
| X8 | Forced decisions reduce overreliance but are rated worst (B17). | Few decisions, each answerable in a word (Q7). |
| X9 | Involving the person in planning helps fix imperfect plans but does not calibrate trust and can worsen a good plan (B14). | Ask the person for decisions and assumptions only. Do not ask them to edit steps. |

## Limits of this evidence

- No study tests a brief-plus-detail layout for plan review. Q1 to Q4 are inference from adjacent measurements and document practice.
- The length figures (200 lines, one to two pages, 10 to 20 pages) are expert opinion. No source measures plan length against approval quality.
- The local measurement is one plan.
- Most agent measurements used 2023-2025 models. B20 measured model judges, not people. B24 measured one small model.
- B8's shares, B24 and several toolkit facts were read through a model-summarizing fetch. The facts marked A29, A30, A31, A32, B9-B21, B23, C7, C8, C10-C13 were matched against raw page text.
- Not found: measured comparisons of plan granularity, replanning, test-first agent workflows, Markdown against XML for plans, or prose mixed with code identifiers; primary sources for the code-review size limit and for checklist studies.
- Next check, as in `plan-format.md`: run one planning task with and without the Brief layer; compare the time the person takes to approve, the errors they catch in a plan with planted faults, and the executor's DEVIATIONS and BLOCKED counts.
