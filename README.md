# Loop — Oral Presentation Feedback

A UX design project focused on standardizing and streamlining the oral presentation evaluation process, enabling instructors to deliver structured feedback efficiently and students to act on it meaningfully.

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
  - [7.4. High Definition Interfaces](#74-high-definition-interfaces)
- [8. Annex](#8-annex)
- [9. AI Usage Log](#9-ai-usage-log)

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

Loop is delivered as **one main flow and two secondary flows**, 22 screens in total, every one of them wired in the prototype. The flows share screens instead of duplicating them: the evaluation cycle opens the instructor's evaluation list and the student's practice plan, and both return to where they started.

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
| The scope was too wide: six flows in low fidelity, none of them finished. | Three flows delivered in high fidelity — 20 screens, every one wired — and the other three modules documented in Figma with their justification written down. |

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

The evaluation also proposed a usability test that has not been run yet: **task completion rate** for creating and publishing an evaluation, **time-based efficiency** for scoring one student, and the **System Usability Scale (SUS)**, with five instructors and five students, aiming at a SUS of 68 or more for both groups. No SUS score is reported here because none was measured.

---

### 7.4. High Definition Interfaces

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
- 📄 **[Hi-Fi Interfaces — Loop (PDF)](documents/Loop-High-Fidelity-Interfaces.pdf)**
  Full deck of the final interfaces: 22 screens across the three flows, including the changes from the heuristic evaluation, plus the navigation diagram of each flow.
- 📘 **[AI Usage Log](./AI_USAGE_LOG.md)**
  The mandatory declaration of what the AI assisted, how, and with which decisions.

<img width="900" alt="High definition — Preparation" src="assets/images/hd-preparation.png" />

---

## 8. Annex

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

## 9. AI Usage Log

The course's AI policy requires declaring every artifact that received AI assistance, the tool and model used, and a decision trace per artifact. That declaration is kept in a separate annex so it can be read without the rest of the documentation:

📘 **[AI Usage Log — Loop](./AI_USAGE_LOG.md)**

It covers the scope of the assistance (prototype logic only: variables, interactions and states on screens designed by the team), the artifact inventory, at least three reasoned decisions per assisted artifact, the artifacts produced without AI assistance, and the assisted internal analysis that is not delivered.

---

*Course: User Experience Design | 2026*
