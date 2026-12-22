# AI Usage Log — Loop

> Mandatory annex for the course's AI usage policy.
> Milestone 1: AI assisted only the **implementation of the prototype logic**
> (variables, interactions and states) on screens designed by the team.
> Research, personas, canvas, flow, sketches and low-fi are our own production.
> Milestone 2: AI is also a design object. The Human-AI layer (README §8) is
> traced here as HAI-01 onwards.

---

## 1. Scope

| Milestone | Scope of AI |
| --- | --- |
| Milestone 1 | Only HD interface iteration (class workshop). |
| Milestone 2 | AI is also a design object. |

This document covers **Milestones 1 and 2**. HD and SYS entries belong to Milestone 1 and its corrections; HAI entries belong to Milestone 2.

## 2. Tools used

| Tool | Access | Model | Artifacts assisted |
| --- | --- | --- | --- |
| OpenCode + Figma MCP | Remote server `mcp.figma.com` | DeepSeek V4.1 Flash | HD-06, HD-07 and internal analysis (see §7) |
| Claude Code + MCP | Figma MCP (official plugin) | Claude Opus 5.5 (`claude-opus-5-5`) | HD-01 to HD-05, HD-08, SYS-01, HAI-01 to HAI-05, A11Y-01 |
| Mermaid CLI (local) | `@mermaid-js/mermaid-cli` | — | Internal analysis only (see §7) |

> Local log of the Claude Code session: 2026-11-11, 46 `use_figma` calls and 11 screenshots.
> Second session, 2026-12-15, on OpenCode + Figma MCP: the verified practice
> screens and the two bridge screens (HD-06, HD-07) were implemented in the same
> file, after the scope review requested in the course feedback.

## 3. Our own process before Figma

Our own work existed before, and outside of, any AI assistance:

1. **Hand sketches** of the main feature screens, produced in class on paper (`documents/bocetos/`). The application was first conceived **for mobile**.
2. **Low-fi wireframes** in Figma (page `Lo-fi Wireframes`): scope redefined to **six flows**, already on desktop. Documented in the project repository: [`documents/Low-fi wireframes.pdf`](documents/Low-fi%20wireframes.pdf) (27 annotated boards).
3. **HD** built on top of the low-fi, not on the sketches. The visual design of the screens is the team's; AI assistance was limited to implementing their logic in the prototype (variables, interactions and states).

**Why the device changed:** on the course instructor's recommendation. The text
density of the screens — notes, rubric, AI summary and action plan — made the
mobile view unviable without sacrificing legibility. Typographic hierarchy and
legibility were prioritised over portability. The sketches are kept as a record
of that exploration and of the scope change.

Between the sketches and the low-fi, the team reduced the scope by its own decision:

| Aspect | Sketch | Final HD |
| --- | --- | --- |
| Device | Mobile | Desktop 1440×1024 |
| Rubric | 3 levels with faces | 4 levels with score and weighting |
| Chat with the instructor | Present | Out of scope |
| Create course / modules | Present | Out of scope |
| Meeting scheduling | Present | Kept (R1–R4) |

The sketches cover **screens**, not the path between them. The navigation flow was
produced afterwards by the team, when ordering those screens in the prototype.

After the course feedback, the high-fidelity scope was narrowed to **three flows**
out of the six explored in low fidelity. The exclusions and their justification are
documented in the project README, section 5.1. The six low-fi flows are kept as
exploration evidence.

Evidence: original PDFs in `documents/bocetos/` and the `Lo-fi Wireframes` page.

## 4. Artifact inventory

| ID | Artifact | AI-assisted? | Scope of the assistance |
| --- | --- | --- | --- |
| HD-01 | Live evaluation (`01`) | Yes | Prototype logic (variables, interactions, states) |
| HD-02 | Generating / reviewing AI feedback (`01b`, `01c`) | Yes | Prototype logic (variables, interactions, states) |
| HD-03 | Results panel (`02`) | Yes | Prototype logic (variables, interactions, states) |
| HD-04 | Cycle closure (`03a`, `03b`) | Yes | Prototype logic (variables, interactions, states) |
| HD-05 | Access (`A1`, `A2`) | Yes | Prototype logic (variables, interactions, states) |
| HD-06 | Verified practice (`04`–`07`) | Yes | Prototype logic (variables, interactions, states) |
| HD-07 | Bridge screens (`01a`, `02a`) | Yes | Prototype logic (variables, interactions, states) |
| HD-08 | Heuristic evaluation fixes (`01d`, `03c`, `01c`, `A1`, `A2`, `01a`, `02a`) | Yes | Triage support, screen construction and prototype wiring; the team decided which findings to fix, defend or leave out |
| SYS-01 | Components and variables | Yes | Prototype logic (variables, interactions, states) |
| BOC-01 | Hand sketches (class) | No | — |
| RES-01 | Research, benchmark, personas | No | — |
| CAN-01 | Problem and value proposition canvas | No | — |
| FLW-01 | Navigation flow (original, 5 screens) | No | Team's own production |
| FLW-02 | Navigation flow delivered with the README (§5.1) | Yes | Mermaid layout and source; the team defined and validated the flows |
| HAI-01 | AI feature definition (README §8.1) | Yes | Drafting of the section text from the personas, the CJM and the existing screens; the team defined the feature and its limits |
| HAI-02 | Autonomy contract (README §8.2) | Yes | Classification of the feature's actions into autonomy levels, from behaviour already designed and decided by the team |
| HAI-03 | Error and uncertainty design (README §8.3, screens `01e`, `07b`, `07c`) | Yes | Error matrix proposal, construction of the three error screens and their prototype wiring; the team decided each response |
| HAI-04 | Human-AI guidelines self-audit (README §8.4) | Yes | First verdicts and evidence per guideline from the screens, and the G2 fix in `04`; the team validated the verdicts and chose what to fix |
| HAI-05 | AI behaviour evaluation plan, Wizard of Oz (README §8.5) | Yes | Research questions, wizard protocol, tasks, targets and decision rules; the team set and validated the targets |
| A11Y-01 | Accessibility review (README §7.4) and contrast fixes | Yes | Contrast and target-size measurement in Figma, review by disability type from the course workshop, and the token and component fixes; the team decided what to fix |
| LOFI-01 | Low-fi wireframes (six flows) | No | — |

## 5. Decision trace

Format: every assisted artifact requires **at least 3 reasoned decisions**.
`Accepted` = the proposal was kept · `Corrected` = it was modified · `Rejected` = it was discarded.

The written decision is the main evidence; the screenshot is reinforcement, not a requirement.

### HD-01 · Live evaluation (`01`)

**General instruction:** Implement the live evaluation logic: single selection per criterion, live weighted grade, and "Finish" locked until the 4 criteria are complete.
**What the AI produced:** The grade variables and the rubric interactions; the first version chained the calculation and the hover got stuck.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Single selection per criterion using one variable per criterion | Corrected | It prevents double selection and allows recalculating the grade live; component states did not achieve it. |
| 2 | Read variables before writing in the same click | Corrected | Early versions chained the calculation over already-modified variables and the result was out of sync. |
| 3 | "Finish" locked until the 4 criteria are complete | Corrected | Solved with a single-block conditional: the prototype does not support nested conditionals. |
| 4 | Hover with a layer + variable, not "While hovering" | Corrected | With variants bound to a variable the hover got stuck; `Hover Surface` and `ui/hover/*` were used. |
| 5 | Grade text bound to a STRING variable | Corrected | Text only accepts STRING variables, not numeric ones; the variable type was adjusted. |

**Evidence:** final frame screenshot (optional).

### HD-02 · Generating / reviewing AI feedback (`01b`, `01c`)

**General instruction:** Implement the automatic transition between "generating" and "review", and the return actions for Regenerate, Cancel and Publish.
**What the AI produced:** The reactions and the 1.8 s timeout; several interactions were trimmed when written through the API.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Automatic 1.8 s transition between "generating" and "review" | Accepted | It simulates processing time without requiring an action from the instructor. |
| 2 | Re-read saved reactions after creating them through the API | Corrected | Figma trimmed interactions when written through code; without re-reading, states were dead. |
| 3 | "Regenerate" returns to the loading state without duplicating triggers | Corrected | Figma merges interactions by trigger type: we verified there were not two "On click" on the same node. |
| 4 | Close or cancel return to `01` without losing the evaluation state | Corrected | State lives in page variables, not in the frame, so it does not reset on navigation. |

**Evidence:** final frame screenshot (optional).

### HD-03 · Results panel (`02`)

**General instruction:** Unify the task state with the cycle closure screen and derive the bar, the counter and the banner from it.
**What the AI produced:** A first version with state duplicated per screen and text computed separately.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Task state shared with `03a` through `plan/taskN` | Corrected | The first version duplicated state per screen; it was unified into one variable per task. |
| 2 | Bar, "N of 3" text and banner derived from the same variable | Corrected | Deriving them separately desynchronised them when checking and unchecking. |
| 3 | Orange notice visible only while tasks are outstanding | Corrected | Single-block condition: at 3/3 it hides and the green banner appears. |
| 4 | Entry to cycle closure only when the plan is complete | Corrected | Without the condition, the button allowed closing the cycle with outstanding tasks. |

**Evidence:** final frame screenshot (optional).

### HD-04 · Cycle closure (`03a`, `03b`)

**General instruction:** Implement the lock on "Start Presentation 3" until the three tasks are confirmed.
**What the AI produced:** The modal with a close button and the button enabled by default; it was corrected to a total condition.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Modal without a close button (✕) | Rejected | Poka-Yoke: cycle closure must force the previous review; the close control in the proposal was removed. |
| 2 | "Start Presentation 3" enabled only at 3/3 | Corrected | The button was enabled by default; it was conditioned on the three tasks being confirmed. |
| 3 | Toggles validated in any order | Corrected | With order-based conditionals, checking out of sequence made the button disappear; a single total condition was used. |

**Evidence:** final frame screenshot (optional).

### HD-05 · Access (`A1`, `A2`)

**General instruction:** Apply the link hover and connect the step between A1 and A2.
**What the AI produced:** The hover variants; simulating form validation was discarded.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Link hover with `ui/hover/*` variables | Accepted | Same pattern as the rest of the prototype, with no nested states that get stuck. |
| 2 | A1 ↔ A2 as separate screens, not as variants | Corrected | Resolving them as states of the same component prevented keeping two different forms. |
| 3 | Do not simulate form validation | Rejected | Adding fictional error states was discarded: the prototype does not validate real data. |

**Evidence:** final frame screenshot (optional).

### HD-06 · Verified practice (`04`, `05`, `06`, `07`)

**General instruction:** Implement the verified practice flow: a plan with verifiable tasks, a recording screen, metrics computed from the recording, and a result that closes the cycle only when the verifiable tasks are proven.
**What the AI produced:** A first version that scored every rubric criterion from the recording and let any task be ticked by hand, which contradicted the course requirement that closure depends on verification.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Metrics limited to what the audio can evidence | Corrected | Duration, pace, pauses, fillers and volume can be measured; subject mastery cannot. The five metrics feed only "Tono de voz" and "Manejo del tiempo". |
| 2 | Thresholds fixed by the team, not suggested by the AI | Corrected | 5:00–7:00 min, 120–150 ppm, at most 6 pauses over 2 s, at most 5 fillers and at least 85% volume are course rules; the AI only reports the measurement. |
| 3 | Only mechanisable tasks close the cycle | Corrected | "Rehearse out loud" and "time the sections" are verified from the recording; "practise looking at the audience" stays self-declared and is labelled as such. |
| 4 | Automatic 2.5 s step from analysing to result, with click as fallback | Corrected | The interactivity API rejected the timeout on the review actions; it was rebuilt with the legacy reaction setter and kept a click trigger so the flow never blocks. |

**Evidence:** final frame screenshot (optional).

### HD-07 · Bridge screens (`01a`, `02a`)

**General instruction:** Remove the abrupt jumps between roles and contexts detected in the course feedback, without adding new flows.
**What the AI produced:** A proposal to route every seam through a single intermediate screen, which mixed instructor preparation with student confirmation.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | An instructor preparation screen before the live class | Accepted | Signing in used to drop the instructor into a class already in progress; `01a` shows the start checklist, the notes for the AI and the waiting room, mirroring the student's preparation screen. |
| 2 | A publication confirmation before the student panel | Accepted | Publishing jumped from the instructor's review straight into the student's results; `02a` confirms what was published and who received it before showing the other role's side. |
| 3 | One bridge screen for the closure instead of a third closure screen | Rejected | A `03c` would have duplicated the closure state; routing `03a`, `03b` and `E5` into `01a` reuses one screen and keeps a single source of truth. |
| 4 | Re-point "Finish & next" to the next evaluation in the list | Corrected | It was a defect rather than a seam: finishing one student's evaluation landed on that student's results instead of the next student. |

**Evidence:** final frame screenshot (optional).

### HD-08 · Heuristic evaluation fixes (`01d`, `03c`, `01c`, `A1`, `A2`, `01a`, `02a`)

**General instruction:** Review the 15 findings of the peer heuristic evaluation against the current prototype, separate what is really critical from what is defensible, and apply the fixes inside the delivered flows.
**What the AI produced:** A triage of the 15 findings and the screens and interactions for P12, P13, P1 and P7; for P7 it presented two options and the team chose one.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Fix only P12, P7, P13 and P1; defend P8, P4, P15 and P6; leave P14, P9, P10 and P11 out | Accepted | Each finding was checked against the current file and the delivery scope, not only by its criticality score. Four of them target modules already excluded in §5.1, and three icon complaints did not reproduce in the current file. |
| 2 | Publish confirmation as a full screen with a scrim (`01d`) plus "Undo" in `02a` | Accepted | It follows the evaluators' proposal and the existing modal pattern of the file; a native overlay could not get a dimmed background through the API. |
| 3 | "No alcancé" lets the student continue instead of keeping the hard block | Accepted | The AI presented two options: keep the Poka-Yoke block and add only an exit, or let the student continue and show the pending task to the instructor in `01a`. The team chose the second: honest data is worth more than a block that pushes students to lie. |
| 4 | Sign-in wording in the user's terms, without the word "SSO" | Accepted | The finding was about H2, so the fix uses the words a user already knows ("cuenta de la universidad", "contraseña de Loop"); Roberto, the persona least familiar with technology, would not recognise "SSO". |
| 5 | The new `03c` is a closure state, not the bridge screen rejected in HD-07 | Accepted | It does not duplicate `03a`/`03b`: it records a task that was not reached, which no other screen represented. |

**Evidence:** the peer evaluation document (Taller 5, 9 December 2026); README §7.3; screens `01d` and `03c` in the PDF deck.

### SYS-01 · Components and variables

**General instruction:** Keep the logic in variables and clone variants while preserving their references.
**What the AI produced:** Variants cloned without `componentPropertyReferences` and logic inside components.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Prototype logic in variables, not inside components | Corrected | With logic in variants, every variant change lost the interaction. |
| 2 | Re-link `componentPropertyReferences` when cloning variants through the API | Corrected | The copy lost the text, icon and visibility references, and the instance showed default values. |
| 3 | Inspect with `skipInvisibleInstanceChildren = false` | Corrected | By default the API hides invisible children of instances, and the hover layers could not be found. |

**Evidence:** final frame screenshot (optional).

### FLW-02 · Navigation flow delivered with the README

**General instruction:** Turn the wired prototype into navigation diagrams that a reviewer can compare against Figma, covering the three delivered flows.
**What the AI produced:** A single diagram with the three flows side by side; at README width the labels became unreadable and the closure edges crossed the whole canvas.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | One diagram per flow instead of a single combined diagram | Corrected | With 20 screens the single diagram was unreadable once scaled to README width; splitting by flow keeps every label legible. |
| 2 | Node labels use the prototype screen IDs (`01a`, `E3b`, `04`…) | Accepted | A reviewer can match every node to a Figma frame without a legend. |
| 3 | The three out-of-scope modules stay out of the diagrams as a written note | Rejected | Drawing them as disconnected nodes would suggest they are implemented. |
| 4 | Cross-flow entries drawn as dashed pills, never as duplicated screens | Accepted | A screen keeps a single node and a single owner; the exit and re-entry between flows stay explicit. |

**Evidence:** `assets/navigation-flow.png`, `assets/create-evaluation-flow.png` and `assets/verified-practice-flow.png` in the project repository; the Mermaid sources and the render script are in `documents/navigation-flow/`.

### HAI-01 · AI feature definition (README §8.1)

**General instruction:** Describe the single AI feature required by Milestone 2, justified from the UX Personas and the Customer Journey Map, using the behaviour already designed in the prototype.
**What the AI produced:** A first proposal that treated the feedback draft (`01b`, `01c`) and the practice analysis (`06`, `07`) as two separate features and asked the team to choose one of them.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | One feature with two moments, *Suggest* and *Follow up*, linked by the action plan | Corrected | The team pointed out that the AI integrated in Loop covers both the feedback suggestion and the follow-up of the practice rehearsals. Choosing one would have dropped half of the designed behaviour; the action plan is what the first moment proposes and the second one verifies. |
| 2 | The AI never produces the grade nor the thresholds | Accepted | Already decided in HD-01 (weighted formula) and HD-06 #2 (thresholds are course rules). The section lists it as a deliberate limit, not as a missing capability. |
| 3 | Only what the recording can prove is verified | Accepted | Already decided in HD-06 #1 and #3. It sets the boundary between *verified* and *self-declared* in the feature description. |
| 4 | Nothing reaches the student without the instructor's confirmation | Accepted | Already decided in HD-02, HD-07 #2 and HD-08 #2 (`01d` and undo in `02a`). It defines who has the last word in the first moment. |

**Evidence:** README §8.1; screens `01c` and `07`.

### HAI-02 · Autonomy contract (README §8.2)

**General instruction:** Classify every action of the AI feature as *does it alone*, *does it and notifies*, *asks permission* or *never does it*, justified by the cost of an error and its reversibility, using the behaviour already present in the prototype.
**What the AI produced:** A nine-action contract derived from the screens, a decision rule for the four levels, and the gap it exposes in action 5 (a verification cannot be disputed).

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Publishing asks permission and keeps a 5-minute undo | Accepted | Decided after the heuristic evaluation (HD-08 #2, finding P12): the classification documents it, it does not create it. |
| 2 | Closing the cycle and declaring a task as not reached are never done by the AI | Accepted | Decided in HD-04 #1 (the closure forces the student's own review) and HD-08 #3 (*No alcancé* is the student's declaration, shown to the instructor). |
| 3 | Only measurable tasks are verified; the rest stay self-declared | Accepted | Decided in HD-06 #3. In the contract it becomes the *never* level for tasks the recording cannot show. |
| 4 | Grade and thresholds are outside the AI's reach | Accepted | Decided in HD-01 (weighted formula) and HD-06 #2 (thresholds are course rules). |

**Evidence:** README §8.2; screens `01c`, `01d`, `02a`, `07` and `03b`.

### HAI-03 · Error and uncertainty design (README §8.3, `01e`, `07b`, `07c`)

**General instruction:** Design at least three errors of the AI feature, with their type, cost for the user and designed response, and build the screen for each one in the prototype.
**What the AI produced:** Three error screens (a draft that contradicts the rubric, a recording that cannot be analysed, a measurement near the threshold) and a fourth response: a dispute path that let the student ask the instructor to review any measurement, with a notice on the results panel.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | In `01e`, the AI flags the contradicting sentence but does not block publishing | Accepted | The instructor keeps the last word, consistent with the autonomy contract; the warning and *Quitar la frase* make the fix one click away. |
| 2 | In `07b`, nothing is verified from a partially measured recording | Accepted | Verifying from partial data would be a guess; repeating the practice costs less than a false verification. |
| 3 | A dispute path from the student to the instructor for any measurement | Rejected | It adds workload to the instructor: with a full section, reviewing the same request from several students becomes tedious. It was removed from `07`, `07c` and `02`; `07c` ends in *Repetir práctica*, and the residual risk is declared in §8.3. |

**Evidence:** README §8.3; screens `01e`, `07b` and `07c`; starting points *Error IA 1–3* in the prototype.

### HAI-04 · Human-AI guidelines self-audit (README §8.4)

**General instruction:** Audit the AI feature and the screens it affects against the 18 guidelines of Amershi et al. (2019), with a verdict and screen evidence for each one.
**What the AI produced:** A first audit with 10 *Meets*, 4 *Partial*, 2 *Does not meet* and 2 *Not applicable*, the evidence for each verdict, and a list of fixes ordered by cost.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Keep the verdicts as proposed, including the negative ones | Accepted | The team checked them against the screens. An audit with every guideline met would not be credible, and the *Partial* and *Does not meet* verdicts are what show judgment. |
| 2 | Fix G2 now with one line in `04` about recording conditions | Corrected | It was the cheapest fix and it prevents error 2 of the matrix. The screen was changed, and the verdict moved from *Partial* to *Meets*. |
| 3 | Leave G6, G9, G13, G15 and G17 as declared gaps for a next iteration | Accepted | They need new features (per-student thresholds, a global switch, learning from edits). G9 stays partial by the team's own decision in HAI-03. |

**Evidence:** README §8.4; screen `04`.

### HAI-05 · AI behaviour evaluation plan, Wizard of Oz (README §8.5)

**General instruction:** Plan how the AI behaviour would be validated with users, simulating the AI with a Wizard of Oz protocol, and connect it to the usability test proposed by the heuristic evaluation.
**What the AI produced:** Four research questions, the wizard protocol for both moments, five tasks with targets, a technical check for false verifications, and rules for what would change the design. The first proposal set the publishing target at 3 minutes and treated the expected practice duration (5:00–7:00) as a fixed course rule.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Publishing target of 5 minutes, not 3 | Corrected | About 5 minutes pass between one presentation and the next in the team's classes; the target follows that real gap instead of an estimate. |
| 2 | The expected duration comes from each evaluation, not from a course rule | Corrected | Every presentation has its own length. The duration already came from *Tiempo por estudiante* in `E2`; README §8.1 and §8.2 were corrected, and the helper text in `E2` now says it is also used in the verified practice. This supersedes the 5:00–7:00 course rule recorded in HD-06 #2. |
| 3 | Planted contradiction tested with and without the `01e` warning, with a 5 of 5 target only when the warning is shown | Accepted | The run without the warning is the baseline that shows whether instructors over-trust the draft. |
| 4 | The remaining targets and decision rules, and Q4 measured offline against hand-coded ground truth | Accepted | A wizard cannot make a model's mistakes, so the false-verification bar (1 in 20 or fewer) is set before any model replaces the wizard. |

**Evidence:** README §8.5; helper text in screen `E2`.

### A11Y-01 · Accessibility review (README §7.4)

**General instruction:** Review the whole product with the accessibility workshop of the course (visual, auditory, motor and cognitive disabilities and the adjustments each one needs), measuring in Figma what can be measured.
**What the AI produced:** A measurement of contrast and target size over the 25 delivered screens, a review table by disability type, a list of accessibility settings, and the fixes for the failures found.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Review by the four disability types of the workshop, not by a generic checklist | Accepted | It follows the course material, which frames accessibility as the adjustments an application offers to each type of disability. |
| 2 | Fix the 9 contrast failures and the 10 links under 24 px now | Accepted | They were measurable and cheap to fix at the source: two colour tokens, one component variant and the Link component. A second measurement confirmed it. |
| 3 | Disabled buttons keep their low contrast | Accepted | WCAG exempts inactive controls, and each one explains in text why it is disabled. |
| 4 | Accessibility settings and the audio alternative are proposed, not designed | Accepted | They need new screens; the review declares them as the next step instead of presenting them as done. |

**Evidence:** README §7.4; tokens `color/text/muted` and `color/text/secondary`, component `AI Button / State=Success`, component `Link`.

## 6. Artifacts without AI assistance

Explicit declaration, by milestone restriction:

- **BOC-01** — Hand sketches from class: our own production, originals in `documents/bocetos/`.
- **RES-01** — User research, benchmark and personas: our own production.
- **CAN-01** — Problem, value proposition and scope canvas: our own production.
- **FLW-01** — Original 5-screen navigation flow: the team's own production. The class sketches cover the screens, not the path.
- **LOFI-01** — Low-fi wireframes for the six flows: our own production from the sketches. Documented in the repository: [`documents/Low-fi wireframes.pdf`](documents/Low-fi%20wireframes.pdf).

## 7. Assisted internal analysis (not delivered as an artifact)

During preparation, navigation diagrams were generated in Mermaid for the team's
internal use, with AI assistance based on the Figma file. Only one of them is
delivered: the diagram in the README (§5.1), declared as **FLW-02**. The rest are
kept off the delivery: their purpose was to detect missing connections and validate
the prototype. They are declared here for transparency.

| Activity | Assistance | Use |
| --- | --- | --- |
| Mermaid diagrams (overview, instructor, student) | AI (OpenCode + Figma MCP) | Internal analysis |
| Screen audit and missing-link detection | AI | Internal analysis |
