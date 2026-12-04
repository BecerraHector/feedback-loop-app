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
| OpenCode + Figma MCP | Remote server `mcp.figma.com` | DeepSeek V4.1 Flash 1017 | Internal analysis only (see §7) |
| Claude Code + MCP | Figma MCP (official plugin) | Claude Opus 5.5 (`claude-opus-5-5`) | HD-01 to HD-05, SYS-01 |
| Mermaid CLI (local) | `@mermaid-js/mermaid-cli` | — | Internal analysis only (see §7) |

> Local log of the Claude Code session: 2026-11-11, 46 `use_figma` calls and 11 screenshots.

## 3. Our own process before Figma

Our own work existed before, and outside of, any AI assistance:

1. **Hand sketches** of the main feature screens, produced in class on paper (`documents/bocetos/`). The application was first conceived **for mobile**.
2. **Low-fi wireframes** in Figma (page `Lo-fi Wireframes`): scope redefined to the **six flows** of the prototype, already on desktop. Documented in the project repository: [`documents/Low-fi wireframes.pdf`](documents/Low-fi%20wireframes.pdf) (27 annotated boards).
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

Evidence: original PDFs in `documents/bocetos/` and the `Lo-fi Wireframes` page.

## 4. Artifact inventory

| ID | Artifact | AI-assisted? | Scope of the assistance |
| --- | --- | --- | --- |
| HD-01 | Live evaluation (`01`) | Yes | Prototype logic (variables, interactions, states) |
| HD-02 | Generating / reviewing AI feedback (`01b`, `01c`) | Yes | Prototype logic (variables, interactions, states) |
| HD-03 | Results panel (`02`) | Yes | Prototype logic (variables, interactions, states) |
| HD-04 | Cycle closure (`03a`, `03b`) | Yes | Prototype logic (variables, interactions, states) |
| HD-05 | Access (`A1`, `A2`) | Yes | Prototype logic (variables, interactions, states) |
| SYS-01 | Components and variables | Yes | Prototype logic (variables, interactions, states) |
| BOC-01 | Hand sketches (class) | No | — |
| RES-01 | Research, benchmark, personas | No | — |
| CAN-01 | Problem and value proposition canvas | No | — |
| FLW-01 | Navigation flow (original, 5 screens) | No | Team's own production |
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

### SYS-01 · Components and variables

**General instruction:** Keep the logic in variables and clone variants while preserving their references.
**What the AI produced:** Variants cloned without `componentPropertyReferences` and logic inside components.

| # | Team decision | Outcome | Rationale |
| --- | --- | --- | --- |
| 1 | Prototype logic in variables, not inside components | Corrected | With logic in variants, every variant change lost the interaction. |
| 2 | Re-link `componentPropertyReferences` when cloning variants through the API | Corrected | The copy lost the text, icon and visibility references, and the instance showed default values. |
| 3 | Inspect with `skipInvisibleInstanceChildren = false` | Corrected | By default the API hides invisible children of instances, and the hover layers could not be found. |

**Evidence:** final frame screenshot (optional).

## 6. Artifacts without AI assistance

Explicit declaration, by milestone restriction:

- **BOC-01** — Hand sketches from class: our own production, originals in `documents/bocetos/`.
- **RES-01** — User research, benchmark and personas: our own production.
- **CAN-01** — Problem, value proposition and scope canvas: our own production.
- **FLW-01** — Original 5-screen navigation flow: the team's own production. The class sketches cover the screens, not the path.
- **LOFI-01** — Low-fi wireframes for the six flows: our own production from the sketches. Documented in the repository: [`documents/Low-fi wireframes.pdf`](documents/Low-fi%20wireframes.pdf).

## 7. Assisted internal analysis (not delivered as an artifact)

During preparation, navigation diagrams were generated in Mermaid for the team's
internal use, with AI assistance based on the Figma file. **They are not delivered
as FLW-01**: their purpose was to detect missing connections and validate the
prototype. They are declared here for transparency.

| Activity | Assistance | Use |
| --- | --- | --- |
| Mermaid diagrams (overview, instructor, student) | AI (OpenCode + Figma MCP) | Internal analysis |
| Screen audit and missing-link detection | AI | Internal analysis |

## 8. Team declaration

We declare that the decisions documented in §5 were made and verified by the team,
that the rationale of each one is defensible without the tool, and that the
artifacts listed in §4 as not assisted received no AI assistance.

| Member | Signature | Date |
| --- | --- | --- |
| Héctor Becerra | | |
| Emilio Jaramillo | | |
| Yasmin Hernández | | |

## 9. Minimum delivery checklist

- [x] Hand sketches attached as PDF in `documents/bocetos/`.
- [x] Low-fi documented in the project repository (`documents/Low-fi wireframes.pdf`).
- [x] General instruction and AI output for the six artifacts.
- [x] Artifact inventory and team signatures.
- [x] Claude Code date and model verified against the local log (2026-11-11).
- [ ] Review the decisions in §5 and confirm they are defensible without AI.
- [ ] Move this document and the sketches into the `feedback-loop-app` repository.
- [ ] Final frame screenshot per artifact (optional; reinforcement only).
