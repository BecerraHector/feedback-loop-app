# AI Usage Log — Loop

> Mandatory annex for the course's AI usage policy.
> Milestone 1: AI assisted only the **implementation of the prototype logic**
> (variables, interactions and states) on screens designed by the team.
> Research, personas, canvas, flow, sketches and low-fi are our own production.

---

## 1. Scope

| Milestone | Scope of AI |
| --- | --- |
| Milestone 1 | Only HD interface iteration (class workshop). |
| Milestone 2 | AI is also a design object. |

This document covers **Milestone 1**.

## 2. Tools used

| Tool | Access | Model | Artifacts assisted |
| --- | --- | --- | --- |
| OpenCode + Figma MCP | Remote server `mcp.figma.com` | DeepSeek V4.1 Flash | HD-06, HD-07 and internal analysis (see §7) |
| Claude Code + MCP | Figma MCP (official plugin) | Claude Opus 5.5 (`claude-opus-5-5`) | HD-01 to HD-05, SYS-01 |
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
