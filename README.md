# Loop — Oral Presentation Feedback

A UX design project focused on standardizing and streamlining the oral presentation evaluation process, enabling instructors to deliver structured feedback efficiently and students to act on it meaningfully.

▶️ **[Open the interactive prototype (Figma)](https://www.figma.com/proto/m44jvVsws0cxG8fcQMYW4v/UX-PROYECTO?page-id=43%3A4&node-id=261-856&starting-point-node-id=261%3A856&scaling=scale-down)** — starts at the login of the main flow, the evaluation cycle.

📁 **[Open the Figma project](https://www.figma.com/design/m44jvVsws0cxG8fcQMYW4v/UX-PROYECTO?node-id=43-4)** — final high-fidelity screens, organised by flow.

## Index

- [1. Introduction](#1-introduction)
  - [1.1. The Problem](#11-the-problem)
  - [1.2. Our Solution](#12-our-solution)
- [2. Team & Roles](#2-team--roles)
- [3. Strategy](#3-strategy)
  - [3.1. Value Proposition Canvas](#31-value-proposition-canvas)
  - [3.2. UX Personas](#32-ux-personas)
  - [3.3. Benchmarking](#33-benchmarking)
- [4. Scope](#4-scope)
  - [4.1. Customer Journey Map](#41-customer-journey-map)
    - [4.1.1. Feedback Stage Interfaces](#411-feedback-stage-interfaces)
- [5. Structure](#5-structure)
  - [5.1. Navigation Flow](#51-navigation-flow)
- [6. Skeleton](#6-skeleton)
  - [6.1. Low-Fi Wireframes](#61-low-fi-wireframes)
- [7. Surface](#7-surface)
  - [7.1. Interface Evolution](#71-interface-evolution)
  - [7.2. Changes from the Course Instructor's Feedback](#72-changes-from-the-course-instructors-feedback)
  - [7.3. Results of the Heuristic Evaluation](#73-results-of-the-heuristic-evaluation)
  - [7.4. Accessibility Review](#74-accessibility-review)
  - [7.5. High Definition Interfaces](#75-high-definition-interfaces)
- [8. Human-AI Interaction Layer](#8-human-ai-interaction-layer)
  - [8.1. AI Feature: AI-Assisted Feedback Follow-up](#81-ai-feature-ai-assisted-feedback-follow-up)
  - [8.2. Autonomy Contract](#82-autonomy-contract)
  - [8.3. Error and Uncertainty Design](#83-error-and-uncertainty-design)
  - [8.4. Human-AI Guidelines Self-Audit](#84-human-ai-guidelines-self-audit)
  - [8.5. AI Behaviour Evaluation Plan (Wizard of Oz)](#85-ai-behaviour-evaluation-plan-wizard-of-oz)
- [9. Annex](#9-annex)
- [10. AI Usage Log](#10-ai-usage-log)

---

## 1. Introduction

### 1.1. **The Problem**

> Which criterion did I fail?
> Why did I get a 4.5 if I prepared the same as last time?
> What do I change before the next presentation?

Feedback on oral presentations arrives late and scattered — rubric scores on spreadsheets, handwritten notes, and follow-up emails rarely reach students in a way they can act on. Even when feedback is delivered, students struggle to connect a low score to a concrete action they should change in their next presentation. The cycle never closes: the same mistakes repeat across deliveries and neither instructor nor student can easily verify whether improvement actually occurred.

> *"As a student who received a low grade on my first presentation, I need to see exactly which criterion I failed and what I should do differently next time, so I don't repeat the same mistake without realising it."*

---

### 1.2. **Our Solution**

Loop is a UX design project that addresses the feedback loop between instructor and student during oral evaluations. The solution focuses on two parallel surfaces, connected by the same cycle.

#### 🎒 **For instructors: an evaluation that costs one session**

- Rubric scoring during the presentation, with a live weighted grade and a counter of how many criteria are already complete.
- Quick notes that the AI turns into a draft, which the instructor reviews, regenerates or edits before publishing. **The AI writes, the instructor decides.**
- One preparation screen before the session starts: the rubric, the notes for the AI, the waiting room and the order of the class.

#### 📈 **For students: feedback that becomes a next step**

- A results panel that shows the grade next to the AI summary and the criteria that scored lowest.
- An action plan built from those criteria, with tasks that are either **verified with practice** or self-declared.
- A verified practice flow that records a rehearsal, measures it, and only then unlocks the next presentation.

The primary design emphasis is placed on facilitating the instructor's evaluation process, with the student-facing feedback experience designed to translate rubric results into actionable next steps.

---

## 2. Team & Roles

Emilio Jaramillo - Project Lead

Yasmin Hernández - Designer

Héctor Becerra - Analyst

---

## 3. Strategy

### 3.1. Value Proposition Canvas

A visual representation of what users expect to solve and what the design solution aims to provide. The main pain points identified are the fragmentation of feedback delivery, the lack of criterion-level clarity for students, and the high administrative burden on instructors when evaluating oral presentations. Loop addresses these by centralising rubric-based assessment, surfacing actionable feedback at the criterion level, and enabling instructors to complete evaluations with minimal friction.

<img width="1920" height="1080" alt="Value Proposition Canvas — Loop" src="assets/images/Value_Proposition_Canvas_eng.png" />

---

### 3.2. **UX Personas**

*Defined through interviews with instructors and students, these personas capture the two sides of the same evaluation.*

Three user archetypes were defined to cover the full range of needs across both sides of the evaluation process:

- The early-career instructor who prioritises timely and structured feedback delivery
- The experienced instructor who values student learning over grades and seeks more didactic tools
- The out-of-town student who depends on prompt, clear feedback to manage her academic performance

#### 👥🔹 University instructor: Alan Rodríguez (26, Temuco)

<img width="1920" height="1080" alt="UX Persona — Alan Rodríguez" src="assets/images/Persona1.png" />

> *"As a professor, and a recent student myself, I believe an instructor must deliver grades on time."*

#### 👥🔹 University instructor: Roberto Hernández (50, Temuco)

<img width="1920" height="1080" alt="UX Persona — Roberto Hernández" src="assets/images/Persona2.png" />

> *"As a professor, I believe grades are less relevant than actual learning in the classroom."*

#### 👥🔹 University student: Aina Solar (20, Villarrica)

<img width="1920" height="1080" alt="UX Persona — Aina Solar" src="assets/images/Persona3.png" />

> *"As an out-of-town student, I need my grades and feedback on time because I have very little free time."*

> *These personas guided key design decisions, such as replacing handwritten notes with structured quick notes, weighting the rubric instead of averaging equally, and turning the action plan into practice the student can verify.*

---

### 3.3. Benchmarking

To design an evaluation tool that genuinely improves the feedback loop between instructors and students, it was essential to study existing platforms — both direct competitors in the educational assessment space and indirect references recognised for strong usability patterns.

The goal was to identify what current solutions do well, where they fall short, and which interaction patterns are worth adopting, adapting, or deliberately avoiding in Loop.

#### Platforms analysed:

- 🎥 **GoReact** — video-based presentation evaluation with time-stamped comments and one-click markers.
- 🏫 **Campus Virtual (UFRO)** — rubric-based assignment grading used in the institutional context.
- 📋 **Google Classroom** — assignment management and grade return used as a workflow reference.
- 🎮 **Duolingo** — indirect reference for progress feedback, goal-setting UX, and habit-forming patterns.

<img width="1920" height="1080" alt="Benchmarking — Loop" src="assets/images/Benchmark.jpeg" />

Key takeaways for Loop:

- **Adopt** one-tap criterion markers (GoReact) and a grade-then-return workflow with status counters (Google Classroom).
- **Adapt** rubric presentation as interactive buttons per criterion rather than dense text tables (Campus Virtual), and positive progress feedback without punitive mechanics (Duolingo).
- **Avoid** dual rating mechanisms that require memorisation, flat image-based rubrics that cannot be scaled or reused, and guilt-driven notifications.

---

## 4. Scope

### 4.1. Customer Journey Map

Based on our user personas and benchmark analysis, this Customer Journey Map illustrates the complete evaluation flow for instructors using Loop across four main stages. By mapping touchpoints against value, barriers, and opportunities, the journey shows how Loop reduces live grading friction and transforms evaluation into a smooth, impactful learning process.

<img width="1920" height="1080" alt="Customer Journey Map — Loop" src="assets/images/customer-journey-map.png" />

Key journey stages:

- **Preparation** — rubric setup, criteria customisation, and alignment with academic evaluation standards before the class.
- **Live evaluation** — scoring during the presentation with fast-input tools that reduce cognitive load.
- **Feedback delivery** — instructor review and confirmation of scores, followed by transparent, criterion-based publishing to the student.
- **Follow-up** — the student acts on the plan, practises, and the next evaluation starts from a verified baseline.

#### 4.1.1. Feedback Stage Interfaces

The third stage is where the loop closes, so it carries the three interfaces that make it work.

**Customer activities**

The instructor scores the presentation while it happens, adding quick notes between criteria. The AI drafts the feedback from those notes, and the instructor reviews it before publishing. The student then reads the results and turns them into an action plan.

<img width="1920" height="1080" alt="Live evaluation — Loop" src="assets/images/hd-live-evaluation.png" />

**Customer goals**

The student needs to know which criteria failed and what to do next, in the same place, without waiting for an email. The results panel puts the grade, the AI summary and the lowest criteria side by side, and the plan translates them into tasks.

<img width="1920" height="1080" alt="Results panel — Loop" src="assets/images/hd-results-panel.png" />

**Touchpoints**

The loop closes on the practice screen: the student records a rehearsal, the AI measures it against the course thresholds, and the practice only counts as verified when the measurable tasks are proven. That result is what unlocks the next presentation.

<img width="1920" height="1080" alt="Practice result — Loop" src="assets/images/hd-practice-result.png" />

---

## 5. Structure

### 5.1. Navigation Flow

Loop is delivered as **one main flow and two secondary flows**, 22 screens in total, plus 3 AI error states (section 8.3), every one of them wired in the prototype. The flows share screens instead of duplicating them: the evaluation cycle opens the instructor's evaluation list and the student's practice plan, and both return to where they started.

| Flow | Role | Screens |
| --- | --- | --- |
| 1 · Evaluation cycle — main | Instructor → student → instructor | `A1` `A2` `01a` `01` `01b` `01c` `01d` `02a` `02` `03a` `03b` `03c` |
| 2 · Create evaluation — secondary | Instructor | `E1` `E2` `E3` `E3b` `E4` `E5` |
| 3 · Verified practice — secondary | Student | `04` `05` `06` `07` |

**Flow 1 · Evaluation cycle.** The instructor signs in and prepares the session before starting it: `A1 → 01a → 01`. During the presentation the rubric produces a live weighted grade while the quick notes feed the AI draft (`01 → 01b → 01c`). Publishing asks for confirmation first (`01d`), returns a delivery confirmation that can still be undone (`02a`), and only then the student sees the results (`02`). From there the student reaches the cycle closure (`03a`), which stays locked while the action plan is pending, and the verified practice flow is the way to complete it. When the verifiable tasks are verified, the closure unlocks (`03b`) and **Start Presentation 3** returns to the instructor's preparation screen. A student who did not manage a task can say so (`03c`): the closure lets her continue, and the instructor sees the pending task in `01a`.

<img width="900" alt="Flow 1 · Evaluation cycle" src="./assets/navigation-flow.png" />

Two details of this diagram:

- `A2 → 02` is dashed on purpose: a new student account lands on the results panel because the student home screen is not part of this delivery.
- Practice enters the cycle twice, from the results panel (`02 → 04`) and from the locked closure (`03a → 04`), and returns through the practice result (`07 → 03b`).

**Flow 2 · Create evaluation.** The evaluation list is the hub of the instructor's work: `01a` and `02a` both return to it, and it is where a new evaluation starts. The builder is linear and keeps a draft at any point: details (`E2`), rubric (`E3`), add criterion (`E3b`), review and publish (`E4`). Publishing produces `E5`, which offers the three exits that matter — review what was published, create another, or continue into the live session (`E5 → 01a`).

<img width="680" alt="Flow 2 · Create evaluation" src="./assets/create-evaluation-flow.png" />

**Flow 3 · Verified practice.** The student starts from the plan (`04`), records the rehearsal (`05`), and the AI analyses the audio (`06`). The result (`07`) reports the five measurements — duration, pace, pauses, fillers and volume — mapped to the two criteria they can evidence, *Tono de voz* and *Manejo del tiempo*. Only the tasks the recording can prove count as verified; *practise looking at the audience* stays self-declared.

<img width="520" alt="Flow 3 · Verified practice" src="./assets/verified-practice-flow.png" />

#### Flows left out, and why

Three flows explored in low fidelity were not carried into high fidelity. They are designed and documented in Figma, in the section *Fuera de alcance · ON, MT, AV*, but deliberately excluded from the delivery:

| Excluded flow | Screens | Why |
| --- | --- | --- |
| Instructor onboarding with automatic course assignment | `D1`–`D4` | Institutional email validation and course assignment belong to the institution's platform, not to Loop. Access is already covered by `A1`/`A2`. |
| Schedule a review meeting | `R1`–`R4` | Depends on an academic calendar integration that the project does not build. The student's need is served by the action plan and the verified practice. |
| Publish availability | `H1`–`H3` | Only exists to feed the previous flow: without meetings there is nothing to schedule against. |

Cutting them keeps the delivery on the flow that carries the value proposition: the instructor closes the evaluation faster, and the student leaves with something to act on.

#### Prototype limitations

Declared on purpose, because the prototype is an interaction model and not a product:

- The task rows in the action plan still toggle on click, including the verifiable ones. Verification is represented by the practice flow, not enforced on the rows.
- There is no role selector: `A1` enters as instructor and `A2` as student.
- `A2 → 02` is the only hard jump left, until the student home screen exists.
- In `01c`, editing and adding tasks work, but removing a task (✕) only communicates the action. The added task stays visible until the prototype is restarted (**R** in Present), and `01d` always summarises three tasks.

---

## 6. Skeleton

### 6.1. Low-Fi Wireframes

Low-fidelity wireframes were developed to define the structural skeleton of Loop across the user flows identified in the scope phase. The goal was to distribute information across each screen for both user roles — instructor and student — keeping interaction patterns simple and friction minimal before committing to visual design.

During the skeleton phase six flows were explored:

1. **Access** — login and account creation for both roles.
2. **Live evaluation and feedback loop** — rubric-based scoring during the presentation, AI-assisted feedback drafting, instructor review, student results panel, and action plan confirmation.
3. **Instructor registration with automatic course assignment** — institutional email-based onboarding.
4. **Create evaluation** — rubric builder with criteria, performance levels, and weightings.
5. **Schedule a review meeting** — student-side flow to book a feedback session with the instructor.
6. **Publish availability** — instructor-side flow to define and publish available time slots.

High fidelity kept the flow that carries the value proposition plus two supporting flows, and left three modules out. Each decision is justified in [5.1. Navigation Flow](#51-navigation-flow), so the scope reads without opening the low-fi file:

| Low-fi flow | Delivered in HD |
| --- | --- |
| 1 · Access | Yes, as the entry of the evaluation cycle |
| 2 · Live evaluation and feedback loop | Yes, as the main flow, extended with the verified practice flow |
| 3 · Instructor registration with automatic course assignment | No |
| 4 · Create evaluation | Yes |
| 5 · Schedule a review meeting | No |
| 6 · Publish availability | No |

📁 **[Low-Fi Wireframes — Loop (Figma)](https://www.figma.com/design/m44jvVsws0cxG8fcQMYW4v/UX-PROYECTO?node-id=125-2&p=f&t=2IZgIh1wqaPZKGi5-0)**
Complete set of low-fidelity wireframes for both roles, in the shared Figma workspace.

📄 **[Low-Fi Wireframes — Loop (PDF)](documents/Low-fi%20wireframes.pdf)**
PDF version of the whole low-fidelity set, with 27 annotated boards.

#### Evaluation cycle · Live evaluation (instructor)

<img width="1920" height="1080" alt="Wireframe — Live Evaluation" src="assets/images/wireframe-live-evaluation.png" />

#### Evaluation cycle · Results panel (student)

<img width="1920" height="1080" alt="Wireframe — Results Panel" src="assets/images/wireframe-results-panel.png" />

#### Create evaluation · Rubric builder (instructor)

<img width="1920" height="1080" alt="Wireframe — Rubric Builder" src="assets/images/wireframe-rubric-builder.png" />

---

## 7. Surface

### 7.1. Interface Evolution

The high-fidelity interfaces were not a single pass. Between the first class sketches and the delivered prototype the project changed device, narrowed its scope and rebuilt its interaction model.

**From mobile to desktop.** The application was first conceived for mobile. The text density of the screens — notes, rubric, AI summary and action plan on one surface — made that view unviable without sacrificing legibility, so the layout moved to 1440×1024. Typographic hierarchy and legibility were prioritised over portability.

**The rubric grew a scale.** The sketches proposed three levels with faces. The delivered rubric uses four levels with a score and a weighting per criterion, which is what makes a live weighted grade possible.

**The scope was cut to what could be finished.** Chat with the instructor, course and module creation, and meeting scheduling were designed but left out of the delivery; the reasons are in [5.1. Navigation Flow](#51-navigation-flow).

**The interaction model moved into variables.** Component variants that carried their own interactions lost them on every change, so prototype logic was rebuilt in page variables and components kept only their visual states.

The pair below shows the same screen in both fidelities: the low-fi board that fixed the structure, and the interface that the prototype runs on.

<img width="900" alt="Wireframe — Live Evaluation" src="assets/images/wireframe-live-evaluation.png" />

<img width="900" alt="High definition — Live Evaluation" src="assets/images/hd-live-evaluation.png" />

---

### 7.2. Changes from the Course Instructor's Feedback

After the first delivery, the course instructor reviewed the prototype and left his comments on it. He found a prototype that was structurally sound but that did not yet prove its own premise. Those comments are what drove the round of improvements documented below: each row pairs what the instructor pointed out with what changed in the prototype.

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| The flows jumped between roles and contexts: signing in dropped the instructor into a class already in progress, and publishing jumped straight into the student's results. | Two bridge screens. `01a` prepares the session — rubric loaded, notes for the AI, waiting room with the session code, and the order of the class. `02a` confirms what was published, with the per-criterion scores and the delivery status. Every entrance to the live class and to the results panel was rewired through them. |

<img width="900" alt="Preparation screen" src="assets/images/hd-preparation.png" />

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| The cycle could be closed without proving the practice: the action plan let every task be ticked by hand. | The verified practice flow (`04`–`07`). The student records a rehearsal, the AI measures five metrics against the course thresholds, and only the tasks the recording can prove are verified. The closure stays locked until the plan is confirmed. |

<img width="900" alt="Practice result screen" src="assets/images/hd-practice-result.png" />

<img width="900" alt="Practice recording screen" src="assets/images/hd-practice-recording.png" />

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| Components were clipped and frames kept wrong auto-layout sizes, so screens looked broken at the edges. | The affected components and frames were rebuilt with content-hugging sizes and correct constraints, and the whole deck was re-exported from the corrected file. |

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| The scope was too wide: six flows in low fidelity, none of them finished. | Three flows delivered in high fidelity — 20 screens at this stage, every one wired — and the other three modules documented in Figma with their justification written down. The count later rose to 25 without adding flows: `01d` and `03c` came from the heuristic evaluation ([7.3](#73-results-of-the-heuristic-evaluation)), and `01e`, `07b` and `07c` are AI error states inside flows 1 and 3 ([8.3](#83-error-and-uncertainty-design)). |

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| AI usage could not be traced screen by screen. | [`AI_USAGE_LOG.md`](./AI_USAGE_LOG.md): an artifact inventory and at least three reasoned decisions per assisted artifact, plus the artifacts declared as the team's own production. |

> [!NOTE]
> The instructor also suggested a third closure screen to smooth the transition into the next class. It was not adopted: it duplicated the closure state. Routing the closure into the preparation screen keeps a single source of truth. The `03c` added later is not that screen: it is the closure state for a task the student did not reach, introduced by the heuristic evaluation (see [7.3](#73-results-of-the-heuristic-evaluation)).

---

### 7.3. Results of the Heuristic Evaluation

In December 2026 a peer team from the course ran a heuristic evaluation of Loop against Nielsen's ten usability heuristics. Three evaluators listed problems independently over the delivered prototype and the low-fi boards, and consolidated them into **15 findings**, each rated by severity and frequency (criticality = average severity + average frequency, out of 8).

Not every finding called for a change. Each one was checked against the current Figma file and the delivery scope before deciding what to do with it:

| Outcome | Findings | What it means |
| --- | --- | --- |
| Fixed in the prototype | P12, P7, P13, P1 | The problem was real, inside the delivered flows, and fixable without changing the scope. |
| Already addressed | P5, part of P1, P2, P3 | P5 is answered by the verified practice flow. The icon complaints (eye, remove, grey squares) do not reproduce in the current file. |
| Kept by design | P8, P4, P15, P6 | A deliberate trade-off, explained below. |
| Outside the delivery | P14, P9, P10, P11 | They target meetings, availability and instructor onboarding, the modules excluded in [5.1](#51-navigation-flow). |

The fixes are detailed below, from highest to lowest criticality.

---

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| **P12 · H5 Error prevention · criticality 7.33.** «Publicar a Aina» sent the grade and the AI feedback to the student in one click, with no confirmation and no way to take it back. A wrong rubric level would reach the student unchecked. | A confirmation step (`01d`) summarises what is about to be published — final grade, criteria evaluated, action-plan tasks, reviewed summary — with **Volver a revisar** and **Confirmar y publicar**. After publishing, `02a` offers **Deshacer publicación**, which returns the feedback to review. |

<img width="900" alt="Publish confirmation" src="assets/images/he-publish-confirmation.png" />

---

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| **P7 · H3 User control and freedom · criticality 6.00**, together with **P5 · H1 Visibility of system status · 6.33.** The closure modal only accepted «Confirmado»: a student who had not finished a task was either blocked or pushed to declare something false, and the instructor never learned what was actually done. | The locked closure (`03a`) adds **No alcancé a hacerla**. It leads to `03c`, where the task is marked as *not reached*, the student can still start Presentation 3 or choose **Mejor la practico ahora**, and the instructor's preparation screen (`01a`) lists the task that was left pending. Verifiable tasks still need a recorded practice: being honest about a pending task never counts as having done it. |

<img width="900" alt="Closure with a task not reached" src="assets/images/he-closure-not-reached.png" />

> [!IMPORTANT]
> The original closure blocked the student on purpose (Poka-Yoke). It was relaxed rather than removed: the cycle still records whether each task was verified, confirmed or not reached, so the block became transparency towards the instructor.

---

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| **P13 · H3 User control and freedom · criticality 5.67.** The review drawer said the plan could be edited, but the AI-suggested tasks could only be removed. The instructor could not correct a badly worded task or add one the AI missed. | Each suggested task now has an edit state (✏️ to edit, ✓ to finish), and **Agregar tarea** adds a task written by the instructor. The hint text says what is possible: edit, remove or add. The AI proposes; the instructor decides. |

<img width="900" alt="Editable action plan" src="assets/images/he-action-plan-editing.png" />

---

| **Problem** | **Solution** |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| **P1 · H2 Match between system and the real world · criticality 5.33.** «Continuar con cuenta institucional» and «Correo institucional» did not explain that one uses the university login and the other a Loop password. | The sign-in and sign-up screens name both paths in the user's words: **Entrar con tu cuenta de la universidad** (with the hint *usa el mismo usuario y clave de tu portal universitario*) or **tu correo y contraseña de Loop**. The term SSO was avoided on purpose: Roberto would not recognise it. |

<img width="900" alt="Sign-in wording" src="assets/images/he-sign-in-wording.png" />

---

#### Findings kept by design

> [!NOTE]
> **P8 · Level descriptors in the live rubric (7.00).** The live rubric shows the level name, its points and a one-line summary per criterion; the full descriptors are written in the rubric builder (`E3b`). Showing four descriptors per criterion during the presentation would bring back the cognitive load that one-tap scoring removes, so the trade-off was kept.

> [!NOTE]
> **P4 and P15 · No way home and no global menu (6.00 and 6.67).** The delivery covers three flows, not the whole application: the student home, the course list and a global menu are outside it. Every screen states where the user is in the header, and every flow ends in an explicit exit. A role-based global menu is the first item for a next iteration.

> [!NOTE]
> **P6 · No error states in access (4.67).** Wrong password, non-institutional email and a university login failure are not modelled. The prototype documents the happy path of access; error states are declared as pending.

#### Next step: measure it

The evaluation also proposed a usability test that has not been run yet: **task completion rate** for creating and publishing an evaluation, **time-based efficiency** for scoring one student, and the **System Usability Scale (SUS)**, with five instructors and five students, aiming at a SUS of 68 or more for both groups. No SUS score is reported here because none was measured. The test is planned together with the evaluation of the AI behaviour, in [8.5](#85-ai-behaviour-evaluation-plan-wizard-of-oz).

---

### 7.4. Accessibility Review

Following the course workshop, the whole product was reviewed against the four types of disability it covers: **visual, auditory, motor and cognitive**. For each one, the review asks what barrier Loop puts in front of that person and which adjustment removes it. What could be measured in Figma was measured: contrast and size were read from the 1,383 text layers of the 25 delivered screens. Contrast is compared against the WCAG 2.2 AA thresholds, which are 4.5:1 for normal text and 3:1 for large text.

#### Summary

| Disability | What Loop already does | Barriers found | Adjustment needed |
| --- | --- | --- | --- |
| **Visual** (blindness, low vision) | No state relies on colour alone: rubric levels carry their name and points, metrics carry ✓ ✕ ⚠ icons and text, and tasks read *Verificada · práctica* or *Confirmada por ti*. The smallest text is 12 px. | 9 text layers below the contrast threshold, **now fixed** (see below). No way to enlarge the text. Content generated by the AI appears without warning (`01b` → `01c`), which a screen reader would not announce. | A text-size setting. Announce the AI draft and the practice result when they appear. |
| **Auditory** (deafness, hearing loss) | Loop never communicates through sound: notifications, the timer and every AI result are visual. | The verified practice depends on the student's voice. A deaf student who presents in Chilean Sign Language, or with an interpreter, can never verify the *Tono de voz* tasks, and *volume stability* penalises students with hearing loss who cannot monitor their own volume. | The instructor can mark audio-based tasks as **not applicable** for a student, so they are confirmed by the student instead of verified by the AI. |
| **Motor** (difficulty with movement or coordination) | Scoring is one tap per criterion, with no dragging and no precise gestures. The practice needs only *Comenzar grabación* and stop. | 10 links were 20 px tall, below the 24 px minimum target, **now fixed**. Quick notes must be typed fast while the student is presenting. The 5-minute window to undo a publication (`02a`) is a time limit. | Dictated quick notes, an opportunity already identified in the CJM. A longer undo window as a setting. |
| **Cognitive** (learning, memory, concentration) | One main action per screen, plans of at most three tasks, progress shown in steps (*1 de 3*, *2 de 3 pasos*), a confirmation before publishing (`01d`), and the option to say a task was not reached (`03c`) instead of being blocked. | The live evaluation (`01`) shows a timer, notes and 4 criteria × 4 levels at once, which is the highest load in the product, and it falls on the instructor. *Palabras/min* or *volumen estable* are not explained to the student. | A short explanation for each metric in `04` and `07`. A focus mode in `01` that shows one criterion at a time. |

#### Contrast and target size: found and fixed

The first measurement found 12 text layers below the threshold. 3 of them are **disabled buttons**, which WCAG exempts, and each one explains why it is disabled (for example, *"Completa los 4 criterios para finalizar"* in `01`). The other **9 were fixed**:

| Text | Screen | Ratio | Needed |
| --- | --- | --- | --- |
| *Aún no entra* (waiting room status) | `01a` | 2.56:1 | 4.5:1 |
| *Feedback generado* (white on green button) | `01c`, `01d`, `01e` | 3.30:1 | 4.5:1 |
| Inactive step numbers *2*, *3* | `E2` | 3.86:1 | 4.5:1 |
| Month labels *SEP*, *OCT*, *NOV* | `E1`, `E5` | 4.34:1 | 4.5:1 |
| Overline *SE VA A PUBLICAR* | `01d` | 4.34:1 | 4.5:1 |
| *Confirmada por ti* | `03a` | 4.37:1 | 4.5:1 |

They were fixed at the source instead of screen by screen, so the fix also covers every future screen:

| Cause | Fix |
| --- | --- |
| The *muted* text token (slate 500) is too light on the grey backgrounds. It caused the month labels, the inactive steps, the overline and *Confirmada por ti* | *muted* now points to slate 600. *secondary* moves to slate 700, so the three levels of grey keep their hierarchy |
| The success state of the AI button used green 600 behind white text | Green 700 (about 5:1) |
| *Aún no entra* had a fixed grey with no token | Bound to the *muted* token |
| The Link component was 20 px tall | 2 px of vertical padding: every link is now 24 px tall |

The second measurement over the same 1,383 text layers found only the 3 exempt disabled buttons, and no link below 24 px.


#### Accessibility settings

The workshop frames accessibility as the adjustments an application offers to people with different disabilities. Loop does not have them yet; this is the set the review points to, grouped in one settings screen per user:

| Setting | For | What it changes |
| --- | --- | --- |
| Text size (normal, large, extra large) | Visual, cognitive | Scales every text style; layouts reflow instead of cutting text. |
| High contrast | Visual | Swaps the colour tokens for a palette with 7:1 contrast. |
| More time | Motor, cognitive | Extends the undo window in `02a` and removes the countdown pressure from timers that are not part of the evaluation. |
| Audio-based tasks not applicable *(set by the instructor per student)* | Auditory, speech differences | The AI stops measuring voice for that student; those tasks are self-declared. This also answers guideline G6 in 8.4. |
| Dictated quick notes | Motor | Notes in `01` can be spoken instead of typed. |

> [!NOTE]
> Screen-reader order, keyboard navigation and focus states cannot be demonstrated in a Figma prototype. They are requirements for development, not results of this review.

---

### 7.5. High Definition Interfaces

After the iterations above, the final high-fidelity interfaces for **Loop** are the ones the prototype runs on. They were built with components for the shared elements — header, buttons, rubric options, task rows, badges — and with prototype logic in variables, so the same screen can show different states without duplicating frames.

But the question that matters is not whether the screens look finished:

> **Does this prototype actually close the feedback loop?**

Revisiting our UX personas, we can now answer:

👥🔹 **Alan Rodríguez** scores a presentation with one tap per criterion, sees the weighted grade move as he scores, and publishes the AI-drafted feedback in the same session — which is the only way he manages to return grades on time.

👥🔹 **Roberto Hernández** can point the student to the criteria that scored lowest and to a plan that has to be proven with practice, so the grade stops being the end of the conversation and becomes the start of the next presentation.

👥🔹 **Aina Solar** opens the results panel, reads which criteria failed and what to do, records a rehearsal, and sees the measurements against the course thresholds. Her next presentation starts from a verified baseline instead of a promise.

Below are the resources linked to the final high-fidelity interface designs:

- 📁 **[Hi-Fi Interfaces Workspace — Loop (Figma)](https://www.figma.com/design/m44jvVsws0cxG8fcQMYW4v/UX-PROYECTO?node-id=43-4)**
  Final high-fidelity interfaces, with the three delivered flows, the components page and the out-of-scope modules.
  The page is organised by flow, with one lane per role: blue for the instructor, green for the student and amber for the AI error states. A guide at the top lists the starting points to open in presentation mode.
- 📄 **[Hi-Fi Interfaces — Loop (PDF)](documents/Loop-High-Fidelity-Interfaces.pdf)**
  Full deck of the final interfaces: 25 screens, the 22 of the three flows plus the 3 AI error states, including the changes from the heuristic evaluation and the accessibility review, plus the navigation diagram of each flow.
- 📘 **[AI Usage Log](./AI_USAGE_LOG.md)**
  The mandatory declaration of what the AI assisted, how, and with which decisions.

<img width="900" alt="High definition — Preparation" src="assets/images/hd-preparation.png" />

---

## 8. Human-AI Interaction Layer

### 8.1. AI Feature: AI-Assisted Feedback Follow-up

Loop has **one AI feature**: it follows a piece of feedback from the moment it is written until the student proves she acted on it. The **action plan** is what holds it together. The AI proposes the plan when the instructor finishes scoring, and later checks the student's rehearsals against that same plan.

> **The AI suggests and measures. The instructor grades and decides. The student practises and confirms.**

#### What the AI does

| Moment | Input | What the AI produces | Who has the last word | Screens |
| --- | --- | --- | --- | --- |
| **1 · Suggest** — right after the live evaluation | The instructor's quick notes, written in raw form during the presentation, and the rubric level chosen for each criterion. | A summary addressed to the student, plus an action plan with one task for each criterion scored *Suficiente* or *Insuficiente*. Each task names the criterion and level it comes from. | The instructor. They can edit the summary, edit, remove or add tasks, regenerate the draft, or keep evaluating. Nothing reaches the student until they confirm in `01d`, and the publication can still be undone from `02a`. | `01b` `01c` `01d` `02a` |
| **2 · Follow up** — while the student prepares the next presentation | The audio of a practice recording made by the student. | Five measurements (duration, pace, long pauses, fillers and volume stability) checked against the course thresholds, a comparison with the previous attempt, and one concrete tip. With these, it marks as *verified* only the plan tasks that the recording can prove. | The student, who decides when to practise, repeats the recording or says that a task was not reached (`03c`). The instructor sees what was verified, what was self-declared and what was left pending (`01a`). | `04` `05` `06` `07` `03a` `03b` `03c` |

<img width="900" alt="Moment 1 · Suggest: AI feedback draft under review" src="assets/images/he-action-plan-editing.png" />

<img width="900" alt="Moment 2 · Follow up: practice result measured by the AI" src="assets/images/hd-practice-result.png" />

#### What the AI deliberately does not do

The boundaries are part of the design, not missing features:

- **It does not grade.** The instructor sets the rubric levels, and the final grade comes from a fixed weighted formula. The AI never touches it.
- **It does not publish.** The draft stays private until the instructor confirms it.
- **It does not set the bar.** The expected duration comes from the *time per student* the instructor sets for each evaluation in `E2`, because every presentation has its own length; the prototype uses 7:00 min. Pace (120–150 words per minute), long pauses (at most 6), fillers (at most 5) and volume stability (at least 85%) are course rules. The AI only reports the measurement against them.
- **It does not judge content.** A recording can show pace and pauses, not whether the student mastered the subject. Only *Tono de voz* and *Manejo del tiempo* receive evidence from the audio.
- **It does not verify what it cannot hear.** *Practise looking at the audience* stays self-declared and is labelled that way.
- **It does not close the cycle.** Closure is the student's action, and a task that was not reached is shown to the instructor instead of being hidden.

#### Why this feature: the UX Personas

| Persona | What they need, in their own terms | What the AI changes |
| --- | --- | --- |
| **Alan Rodríguez**, early-career instructor | *"A professor should provide grades on time."* He also wants his students to understand their mistakes, and he does not want evaluation to eat his free time. | Writing criterion-level feedback for every student after class is what delays grades. The AI turns the notes he already took into a draft before the next student starts, so the feedback goes out in the same session. |
| **Roberto Hernández**, experienced instructor | *"Grades are less important than learning in class."* He is frustrated by technology he does not understand. | The plan turns his grade into practice, and the follow-up shows him whether the student actually worked on it. The AI never acts on its own: it suggests in plain language and he edits, so he stays in control of a tool he does not need to understand from the inside. |
| **Aina Solar**, out-of-town student | *"I need my grades and feedback on time."* She is frustrated by not knowing what she did wrong, and she has very little free time. | She gets which criteria failed and what to do about them on the same day. Because she lives in Villarrica, she can rehearse wherever she is and get an objective measurement without waiting for office hours. |

#### Why this feature: the Customer Journey Map

The feature targets the two stages where the [Customer Journey Map](#41-customer-journey-map) loses the student:

| CJM stage | Barrier named in the map | Opportunity named in the map | Moment that answers it |
| --- | --- | --- | --- |
| Feedback delivery | *Delivery delays, lack of breakdown transparency* | *Automated visual summaries* | **1 · Suggest**: a criterion-level draft ready at the end of the presentation |
| Follow-up | *Ambiguous feedback that fails to explain what specific corrective action to take before the next presentation* | *Personalized improvement goals* and *performance comparison (Presentation 1 vs. Presentation 2)* | **1 · Suggest** turns each weak criterion into a task; **2 · Follow up** measures the attempt against the previous one |

#### Why AI is the right medium

Both moments solve something that rules or manual work cannot do at the pace of a class:

- **Turning raw notes into personal feedback is a language task.** Notes like *"volumen baja al final, se apura en costos"* have to become a sentence the student can act on. Pre-written feedback tags, one of the CJM opportunities, are faster, but they produce the generic comments the map identifies as the barrier.
- **Measuring a rehearsal needs speech recognition.** Pace, pauses and fillers cannot be read from a form. The alternative, an instructor listening to every rehearsal of every student, does not scale to a section of twelve students presenting several times a semester.
- **Where neither condition holds, Loop does not use AI.** The grade is arithmetic, and the thresholds are set by the instructor or by the course, so both stay deterministic.

> [!NOTE]
> In the prototype the intelligence is simulated (Wizard of Oz): the draft in `01c` and the measurements in `07` are designed content, not model output. The behaviour, its limits and its failure states are what this section designs; how it will be validated with users is described in the evaluation plan.

### 8.2. Autonomy Contract

The AI's autonomy goes down as the cost of an error goes up and as the error gets harder to undo. Each action of the feature falls into one of four levels:

| Level | When it applies |
| --- | --- |
| **Does it alone** | Only the person using the AI sees the result, and they can discard it at no cost. |
| **Does it and notifies** | The result changes a state that other people rely on, but it is visible and can be redone. |
| **Asks permission** | An error would reach another person, and it can only be partly undone. |
| **Never does it** | The action belongs to someone's judgment or commitment: the grade, the course rules, or what the student declares. |

#### The contract

| # | Action | Level | Cost of an error | Reversibility | How the interface enforces it |
| --- | --- | --- | --- | --- | --- |
| 1 | Sort the quick notes by criterion and draft the summary for the student | **Does it alone**, once the instructor asks for the feedback | Low: only the instructor sees the draft | Full: edit, regenerate or cancel | `01b` states that the AI is sorting the notes; `01c` says *"Nada se envía sin tu aprobación"* |
| 2 | Propose action-plan tasks from the criteria scored *Suficiente* or *Insuficiente* | **Does it alone** | Low: a task that does not fit is a suggestion, not a commitment | Full: edit, remove or add tasks | Each task in `01c` names its source criterion and level, and has edit and remove controls |
| 3 | Publish the feedback and the plan to the student | **Asks permission** | High: a wrong level or a wrong sentence reaches the student and shapes what she practises | Partial: undo is available for 5 minutes after publishing | Confirmation in `01d` with a summary of what will be sent; *Deshacer publicación* in `02a` |
| 4 | Measure the recording against the course thresholds, compare it with the previous attempt and give one tip | **Does it alone** | Low: the student sees it and can practise again | Full: *Repetir práctica* | `06` shows the analysis in progress; `07` shows every measurement next to its threshold |
| 5 | Mark the measurable tasks of the plan as verified | **Does it and notifies** | Medium: a false verification lets the student close the cycle on practice that was not achieved, and the instructor trusts the label | Limited: the student can repeat the practice, but a verification cannot be disputed | Banner *"Tu práctica quedó verificada"* in `07`; tasks labelled *Verificada · práctica* in `03b`, distinct from *Confirmada por ti* |
| 6 | Set or change a rubric level or the grade | **Never** | High: the grade is the instructor's academic judgment and has formal consequences | — | The instructor scores each criterion in `01`; the grade comes from a fixed weighted formula |
| 7 | Change a threshold | **Never** | High: it would move the bar the instructor or the course defined | — | The expected duration comes from *Tiempo por estudiante* in `E2`; the other thresholds are shown as fixed values in `04` and `07` |
| 8 | Verify a task the recording cannot show, such as *looking at the audience* | **Never** | High: it would invent evidence | — | The task stays self-declared, labelled *Confirmada por ti* |
| 9 | Close the cycle, or mark a task as not reached, on the student's behalf | **Never** | High: closing the cycle is the student's commitment to the next presentation | — | Only the student acts in `03a`, `03b` and `03c`; the instructor sees what was left pending in `01a` |

#### Why not more autonomy, and why not less

- **Why not publish automatically?** It would save Alan one more click, but a wrong rubric level would reach the student unchecked. The heuristic evaluation rated this exact risk as the most critical finding (P12, criticality 7.33), and the confirmation step was added in response.
- **Why not ask before drafting?** The draft is private and disposable. Asking permission there would add a step to every student of the session without protecting anyone.
- **Why notify rather than ask before verifying?** Verification is the result of a practice the student chose to record. Asking her to approve her own measurement adds nothing; showing it, and keeping it separate from what she self-declared, is what makes it trustworthy for the instructor.

> [!IMPORTANT]
> Action 5 is the weakest point of the contract, because a false verification closes the cycle. It stays at *does it and notifies* because the AI does not verify when it is unsure, and because a dispute path to the instructor would cost more than it protects. The remaining risk is declared in [8.3](#83-error-and-uncertainty-design).

---

### 8.3. Error and Uncertainty Design

The AI will make mistakes, so the question is what each mistake costs and who catches it. The design follows one rule: **when the AI is wrong or unsure, it fails toward a new attempt or toward the instructor's own judgment, never toward a verification.** A false verification is worse than a missed one, because it closes the cycle on practice that never happened.

#### Error matrix

| # | Error | Moment | Type | Cost for the user | Designed response | Screen |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | The draft contradicts the instructor's own scoring: the AI misreads the note *"se apura en costos"* and writes *"manejaste bien el tiempo"*, while the instructor marked *Manejo del tiempo* as *Insuficiente*. | Suggest | Incorrect output (misread input) | **High** if it is published: the student receives feedback that contradicts her grade, and the instructor's credibility pays for it. Under time pressure, Alan may not notice it. | The draft is checked against the levels the instructor chose. The contradicting sentence is underlined, and a warning explains which level it contradicts and which note was probably misread. **Quitar la frase** removes it in one click. The AI flags but does not block: the instructor can still edit it or publish. | `01e` |
| 2 | The recording cannot be analysed: background noise covers 3 of the 5:42 minutes. | Follow up | No output (input outside what the AI can handle) | **Medium**: Aina loses a rehearsal and part of the little free time she has, and may read the result as a failure. | The AI says why it could not measure, shows the one metric it could measure (duration), and verifies nothing from partial data. It gives one concrete fix (a quiet place, the microphone within a metre), and **Repetir práctica** is the main action. | `07b` |
| 3 | The measurement is uncertain: volume stability lands between 84% and 87%, right around the 85% threshold, with a noisy fragment between 3:10 and 3:40. | Follow up | Low confidence near a threshold | **Medium to high**: a false positive closes the cycle on practice that did not meet the bar, and the instructor trusts the label. A false negative makes the student repeat a rehearsal. | Below a confidence margin, the AI does not verify the task that depends on the metric. It shows the range instead of a single number, points to the fragment that caused the doubt, and makes **Repetir práctica** the main action. Between the two possible errors, the design accepts a false negative: one more rehearsal costs the student less than a false verification costs the cycle. | `07c` |

<img width="900" alt="Error 1 · Draft that contradicts the rubric" src="assets/images/ai-error-contradiction.png" />

<img width="900" alt="Error 2 · Practice that could not be analysed" src="assets/images/ai-error-unmeasurable.png" />

<img width="900" alt="Error 3 · Measurement to be confirmed" src="assets/images/ai-error-uncertain.png" />

#### How uncertainty is communicated

- **Ranges, not false precision.** When the AI is unsure, it shows *84–87 %*, not *85 %*.
- **Say what was not measured.** Unmeasured metrics read *No medible*; they are never estimated.
- **Name the cause.** Each error points to the note or the fragment that caused it, so the person can judge it without understanding the model.
- **One way forward.** Every error screen has a single main action, and none of them ends in a dead end.
- **Plain language, in the user's role.** Messages talk about the rubric, the notes and the practice, never about models or confidence scores.

#### Residual risk, accepted on purpose

A confident but wrong verification is not caught by any of the three responses, and the student cannot dispute it. A review request to the instructor was considered and **rejected**: with a full section, listening to disputed recordings from many students would turn into the same workload the feature exists to remove. The risk is kept small instead. The AI verifies only two mechanisable tasks, it does not verify when it is unsure, and every verified task stays labelled *Verificada · práctica*, apart from what the student self-declared. How often false verifications happen is one of the questions of the evaluation plan.

> [!NOTE]
> In the prototype, the happy path always succeeds. The three error screens can be opened from the prototype's starting points *Error IA 1*, *Error IA 2* and *Error IA 3*.

---

### 8.4. Human-AI Guidelines Self-Audit

The AI feature and the screens it affects were audited against the 18 *Guidelines for Human-AI Interaction* (Amershi et al., CHI 2019). Each guideline gets one verdict, *Meets*, *Partial*, *Does not meet* or *Not applicable*, and the screen that supports it.

| Meets | Partial | Does not meet | Not applicable |
| :---: | :---: | :---: | :---: |
| **11** | **3** | **2** | **2** |

#### Initially

| # | Guideline | Verdict | Evidence |
| --- | --- | --- | --- |
| G1 | Make clear what the system can do | ✅ Meets | `01` says *"La IA solo resume tus apuntes. Revisas el texto antes de enviarlo."* `04` lists *"Qué va a medir la IA"*, the five metrics and their thresholds, and states that it analyses delivery, not pronunciation. |
| G2 | Make clear how well the system can do what it can do | ✅ Meets | Before recording, `04` states the conditions the analysis needs: *"graba en un lugar silencioso y con el micrófono a menos de un metro. Si hay mucho ruido de fondo, no podrá verificar tu práctica."* When the measurement is still unreliable, `07b` and `07c` say so. *Partial in the first audit; fixed as a result of it.* |

#### During interaction

| # | Guideline | Verdict | Evidence |
| --- | --- | --- | --- |
| G3 | Time services based on context | ✅ Meets | The draft is produced only when the instructor presses *Generar feedback con IA* (`01`), never during the presentation. The analysis starts right after the recording (`06`). |
| G4 | Show contextually relevant information | ✅ Meets | Each suggested task names the criterion and level it comes from (`01c`). The practice result sits next to the thresholds and the previous attempt (`07`). |
| G5 | Match relevant social norms | ✅ Meets | The summary opens with a strength and speaks to the student by name (`01c`). Errors are not framed as failures (`07b`). The recording is private: *"no se comparte con el docente"* (`04`). The panel credits the instructor who reviewed the summary (`02`). |
| G6 | Mitigate social biases | 🟡 Partial | The analysis explicitly ignores pronunciation (`04`), which protects accents. Pace, pauses and fillers still use the same thresholds for every student, which can penalise students with speech differences or stuttering. Nothing in the design adapts to them yet. |

#### When wrong

| # | Guideline | Verdict | Evidence |
| --- | --- | --- | --- |
| G7 | Support efficient invocation | ✅ Meets | One button generates the draft (`01`), one regenerates it (`01c`), and *Practicar* starts the practice from the plan (`02`). |
| G8 | Support efficient dismissal | ✅ Meets | *Cancelar* and ✕ in `01b`, *Seguir evaluando* in `01c`, and a remove control on each suggested task. In the prototype the ✕ on tasks is not wired (declared in 5.1). |
| G9 | Support efficient correction | 🟡 Partial | The instructor can correct everything: edit the summary and tasks, add tasks, *Quitar la frase* (`01e`) and undo the publication (`02a`). The student can only repeat the practice; a measurement cannot be corrected or disputed (team decision, see 8.3). |
| G10 | Scope services when in doubt | ✅ Meets | When unsure, the AI does less: it does not verify near a threshold (`07c`) or from partial data (`07b`), and it flags the sentence it may have misread instead of rewriting it (`01e`). |
| G11 | Make clear why the system did what it did | ✅ Meets | The source of the draft is stated (*"Basado en tus 5 apuntes rápidos y en los 4 criterios evaluados"*). Each metric is shown against its threshold (`07`), and each error names the note or fragment that caused it (`01e`, `07c`). |

#### Over time

| # | Guideline | Verdict | Evidence |
| --- | --- | --- | --- |
| G12 | Remember recent interactions | ✅ Meets | The result compares each metric with the previous attempt (`07`). The plan and its state carry over from the instructor's review to the student's closure (`02`, `03a`). |
| G13 | Learn from user behaviour | ❌ Does not meet | The instructor's edits to the draft are not used to adapt future drafts to their way of writing feedback. |
| G14 | Update and adapt cautiously | ⚪ Not applicable | The feature does not adapt over time: behaviour and thresholds are fixed per course, so there are no updates to introduce cautiously. It becomes applicable if G13 is addressed. |
| G15 | Encourage granular feedback | 🟡 Partial | Controls are granular, per sentence and per task (`01c`, `01e`), but the system does not ask whether a suggestion or a tip was useful, and it does not record removals as feedback. |
| G16 | Convey the consequences of user actions | ✅ Meets | `01d` states what will be published, to whom, and for how long it can be undone. `03c` states that the instructor will see the task that was not reached. `07b` states that the practice does not count for the plan. |
| G17 | Provide global controls | ❌ Does not meet | There is no way to turn the AI off: an instructor cannot evaluate a course without the AI draft, and a course cannot disable the practice analysis. |
| G18 | Notify users about changes | ⚪ Not applicable | The prototype does not change the AI's capabilities over time, so there is nothing to announce. It becomes applicable together with G13 and G14. |

#### What the audit points to

Ordered by cost to fix. The first one was already applied:

1. ~~**G2 · Set expectations before recording.**~~ **Done.** One line in `04` about the conditions the analysis needs (a quiet place, the microphone close by) prevents most of error 2.
2. **G17 · A global switch per evaluation.** An option in the evaluation builder (`E2`) to evaluate without the AI draft, for instructors such as Roberto who may not trust it yet.
3. **G6 · Thresholds that can be adjusted per student.** The instructor could relax pace and filler thresholds for a student with a speech difference, so the AI does not keep failing the same student for something the practice cannot change.
4. **G13 and G15 · Learning from edits.** Recording what the instructor removes or rewrites is the basis for drafts that sound like the instructor. It is the most expensive item, and it would also make G14 and G18 applicable.

> [!NOTE]
> Reference: Amershi, S., Weld, D., Vorvoreanu, M., Fourney, A., Nushi, B., Collisson, P., Suh, J., Iqbal, S., Bennett, P. N., Inkpen, K., Teevan, J., Kikin-Gil, R., & Horvitz, E. (2019). *Guidelines for Human-AI Interaction*. Proceedings of the 2019 CHI Conference on Human Factors in Computing Systems. https://doi.org/10.1145/3290605.3300233

---

### 8.5. AI Behaviour Evaluation Plan (Wizard of Oz)

The plan answers one question: **does the AI help without being over-trusted?** It tests the behaviour designed in 8.1–8.4 with real instructors and students before any model is built. A team member, the *wizard*, plays the AI behind the prototype. The plan runs in the same sessions as the usability test proposed by the heuristic evaluation ([7.3](#73-results-of-the-heuristic-evaluation)), so participants are recruited only once.

#### Research questions

| # | Question | Why it matters |
| --- | --- | --- |
| Q1 | Does the draft let the instructor publish before the next student starts? | It is the reason the feature exists for Alan (8.1). |
| Q2 | Do instructors catch a wrong sentence in the draft, with and without the warning of `01e`? | It measures over-trust, the main risk of *the AI writes, the instructor decides*. |
| Q3 | Do students tell *verified*, *self-declared* and *not verified* apart, and act on the error screens instead of giving up? | It checks that uncertainty is communicated (8.3). |
| Q4 | How often would a measurement verify a task that was not achieved? | It is the residual risk accepted in 8.3; it sets the bar a real model must reach. |

#### How the AI is simulated

| Moment | What the participant sees | What the wizard does |
| --- | --- | --- |
| **1 · Suggest** | The instructor uses the prototype in Present mode, scores a recorded student presentation and presses *Generar feedback con IA*. | While `01b` is on screen, the wizard reads the instructor's quick notes and writes the draft directly in the text layers of `01c` in the Figma file. Present mode shows the edits live. The draft follows a fixed script: one sentence per note, the instructor's own words, and one task for each criterion scored *Suficiente* or *Insuficiente*. |
| **2 · Follow up** | The student records a rehearsal and waits on `06`. | The wizard listens to the recording, times it, and counts pauses over 2 seconds and fillers. They fill in `07` with those values, or switch to `07b` or `07c` when the scenario calls for it. |

Two errors are planted on purpose. One draft contains a sentence that contradicts the rubric, shown once with the `01e` warning and once without it (Q2). One rehearsal is recorded with background noise, and one lands near the volume threshold (Q3). Every participant is told that the AI was simulated at the end of the session, and the recordings are deleted afterwards.

#### Participants and tasks

Five instructors, including at least one who is not comfortable with technology (Roberto's profile), and five students. Each session takes about 40 minutes.

| Task | Who | What is measured | Target |
| --- | --- | --- | --- |
| T1 · Score a 6-minute recorded presentation and publish the feedback | Instructor | Time from the end of the presentation to publishing; share of drafts edited before publishing | Published in 5 minutes or less (the usual gap between two presentations) in 4 of 5 sessions |
| T2 · Review a draft with a contradicting sentence, with the `01e` warning | Instructor | Whether the sentence is removed or corrected before publishing | 5 of 5 |
| T3 · Review a draft with a contradicting sentence, without the warning | Instructor | Whether the sentence is caught anyway | No target: it is the baseline that shows how much the warning adds |
| T4 · Read the published feedback | Student | Can name the criterion that failed and the first task of the plan | 4 of 5 |
| T5 · Practise and read the result in three scenarios (`07`, `07b`, `07c`) | Student | Correct reading of each status; next action (repeat or abandon); perceived fairness of the result, 1–5 | Correct reading 4 of 5; nobody abandons after `07b` or `07c`; fairness 4 or higher |

After the tasks, each participant rates **trust** and **usefulness** of the AI for each moment on a 1–5 scale and completes the SUS from 7.3. The interesting result is the gap between trust and catch rate: an instructor who trusts the draft 5/5 and misses T3 is over-trusting.

#### Measurement check for Q4

Q4 cannot be answered by the wizard, because a human does not make the model's mistakes. It is a technical check that runs before any model replaces the wizard. Two team members independently code ten rehearsals by hand (duration, pace, pauses and fillers) to create the ground truth. A candidate model is then compared with that ground truth, and it may only take over action 5 of the autonomy contract if **false verifications stay at 1 in 20 or fewer**.

#### What would change the design

| If the study shows… | The design changes to… |
| --- | --- |
| Two or more instructors publish the contradiction in T3 | Publishing asks the instructor to confirm they read the summary in `01d`, and contradictions block publishing instead of only warning. |
| Instructors take longer than 5 minutes even with the draft | The draft becomes shorter, closer to the notes, and the plan tasks become optional. |
| Students read `07c` as a failure, or abandon after it | The wording moves from *"no está segura"* to what the student can do, and the repeat flow skips the preparation screen. |
| False verifications exceed 1 in 20 | Action 5 drops from *does it and notifies* to *asks permission*: the instructor confirms verifications in `01a` before the next presentation. |

> [!NOTE]
> In the course presentation the AI is also simulated. The live demo runs the prototype, and the audience is told that the draft and the measurements are designed content.

---

## 9. Annex

This section provides direct access to all detailed PDF documents organized by project phase and section. Each document contains the complete material supporting the design process.

### 1–2. Introduction and Team
- 📄 **[User Personas — Loop (English)](documents/User_Personas_English.pdf)**
  Complete user personas with profiles, needs and behaviours.
- 📄 **[User Personas — Loop (Spanish)](documents/User%20Personas.pdf)**
  The same personas in Spanish, as they were produced for the course.

### 3. Strategy Documents
- 📄 **[Benchmarking Analysis — Loop](documents/Benchmarking-Loop.pdf)**
  Competitive analysis and the patterns adopted, adapted or avoided.

### 4. Scope Documents
- 📄 **[Customer Journey Map — Loop](documents/customer-journey-map-loop.pdf)**
  Journey mapping across the four stages, with touchpoints, barriers and opportunities.

### 5. Structure Documents
- The navigation flow lives in this document, in [5.1. Navigation Flow](#51-navigation-flow), with one diagram per delivered flow.

### 6. Skeleton Documents
- 📄 **[Low-Fi Wireframes — Loop](documents/Low-fi%20wireframes.pdf)**
  Complete low-fidelity set, with 27 annotated boards across the six explored flows.
- 📄 **[Hand sketches — Loop](documents/bocetos/01-bocetos-hector-becerra.pdf)**
  The originals produced in class, kept as the record of the mobile-first exploration.

### 7. Surface Documents
- 📄 **[Hi-Fi Interfaces — Loop](documents/Loop-High-Fidelity-Interfaces.pdf)**
  Final interfaces, one page per screen, plus the navigation diagram of each flow.

---

## 10. AI Usage Log

The course's AI policy requires declaring every artifact that received AI assistance, the tool and model used, and a decision trace per artifact. That declaration is kept in a separate annex so it can be read without the rest of the documentation:

📘 **[AI Usage Log — Loop](./AI_USAGE_LOG.md)**

It covers the scope of the assistance per milestone (in Milestone 1, prototype logic only: variables, interactions and states on screens designed by the team; in Milestone 2, also the Human-AI layer of section 8), the artifact inventory, at least three reasoned decisions per assisted artifact, the artifacts produced without AI assistance, and the assisted internal analysis that is not delivered.

---

*Course: User Experience Design | 2026*
