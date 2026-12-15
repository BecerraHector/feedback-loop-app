# Loop — Oral Presentation Feedback

A UX design project focused on standardizing and streamlining the oral presentation evaluation process, enabling instructors to deliver structured feedback efficiently and students to act on it meaningfully.

---

## Index

- [1. Introduction](#1-introduction)
  - [1.1 The problem context](#11-the-problem-context)
  - [1.2 The proposed solution](#12-the-proposed-solution)

- [2. Team Members](#2-team-members)

- [3. Strategy Phase](#3-strategy-phase)
  - [3.1 Value Proposition Canvas](#31-value-proposition-canvas)
  - [3.2 UX Personas](#32-ux-personas)
  - [3.3 Benchmarking](#33-benchmarking)

- [4. Scope Phase](#4-scope-phase)
  - [4.1 Customer Journey Map](#41-customer-journey-map)

- [5. Structure Phase](#5-structure-phase)
  - [5.1 Navigation Flow](#51-navigation-flow)

- [6. Skeleton Phase](#6-skeleton-phase)
  - [6.1 Low-Fidelity Wireframes](#61-low-fidelity-wireframes)

- [AI Usage Log](./AI_USAGE_LOG.md)

---

## 1. Introduction

### 1.1 The problem context

Feedback on oral presentations arrives late and scattered — rubric scores on spreadsheets, handwritten notes, and follow-up emails rarely reach students in a way they can act on. Even when feedback is delivered, students struggle to connect a low score to a concrete action they should change in their next presentation. The cycle never closes: the same mistakes repeat across deliveries and neither instructor nor student can easily verify whether improvement actually occurred.

> *"As a student who received a low grade on my first presentation, I need to see exactly which criterion I failed and what I should do differently next time, so I don't repeat the same mistake without realising it."*

### 1.2 The proposed solution

Loop is a UX design project that addresses the feedback loop between instructor and student during oral evaluations. The solution focuses on two parallel surfaces:

- **For instructors:** a streamlined, rubric-based evaluation flow that allows them to score criteria and attach specific comments during or immediately after a presentation, minimising the administrative overhead of grading.
- **For students:** a clear, criterion-level feedback view that shows exactly what failed, what a concrete corrective action looks like, and whether performance improved compared to a previous evaluation.

The primary design emphasis is placed on facilitating the instructor's evaluation process, with the student-facing feedback experience designed to translate rubric results into actionable next steps.

---

## 2. Team Members

- [Emilio Jaramillo] Project Lead
- [Yasmin Hernández] Designer
- [Héctor Becerra] Analyst

---

## 3. Strategy Phase

### 3.1 Value Proposition Canvas

A visual representation of what users expect to solve and what the design solution aims to provide. The main pain points identified are the fragmentation of feedback delivery, the lack of criterion-level clarity for students, and the high administrative burden on instructors when evaluating oral presentations. Loop addresses these by centralising rubric-based assessment, surfacing actionable feedback at the criterion level, and enabling instructors to complete evaluations with minimal friction.

<img width="1920" height="1080" alt="Value Proposition Canvas — Loop" src="assets/images/Value_Proposition_Canvas_eng.png" />

---

### 3.2 UX Personas

Three user archetypes were defined to capture the full range of needs across both sides of the evaluation process:

- The early-career instructor who prioritises timely and structured feedback delivery
- The experienced instructor who values student learning over grades and seeks more didactic tools
- The out-of-town student who depends on prompt, clear feedback to manage her academic performance

#### University instructor: Alan Rodríguez (26, Temuco)
<img width="1920" height="1080" alt="UX Persona — Alan Rodríguez" src="assets/images/Persona1.png" />

> *"As a professor, and a recent student myself, I believe an instructor must deliver grades on time."*

---

#### University instructor: Roberto Hernández (50, Temuco)
<img width="1920" height="1080" alt="UX Persona — Roberto Hernández" src="assets/images/Persona2.png" />

> *"As a professor, I believe grades are less relevant than actual learning in the classroom."*

---

#### University student: Aina Solar (20, Villarrica)
<img width="1920" height="1080" alt="UX Persona — Aina Solar" src="assets/images/Persona3.png" />

> *"As an out-of-town student, I need my grades and feedback on time because I have very little free time."*

---

### 3.3 Benchmarking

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

## 4. Scope Phase

### 4.1 Customer Journey Map
Based on our user personas and benchmark analysis, this Customer Journey Map illustrates the complete evaluation flow for professors using Loop across four main stages (Information Search, Comparison, Booking and Travel)
By mapping touchpoints against value, barriers, and opportunities, the journey shows how Loop reduces live grading friction and transforms evaluation into a smooth, impactful learning process.

<img width="1920" height="1080" alt="Customer Jouney Map - Loop" src="assets/images/customer-journey-map.png" />

key journey stages:
- Information Search: Pre-class rubric setup, criteria customization, and alignment with academic evaluation standards.
- Comparison: Live presentation scoring in the classroom with fast-input tools to reduce cognitive load.
- Booking: Professor review and confirmation of scores, followed by transparent, criterion-based feedback publishing to students.
- Travel: Continuous student performance tracking and long-term learning progress comparison.


---

## 5. Structure Phase

### 5.1 Navigation Flow

Loop is delivered as **one main flow and two secondary flows**, 20 screens in
total, every one of them wired in the prototype. The flows share screens instead
of duplicating them: the evaluation cycle opens the instructor's evaluation list
and the student's practice plan, and both return to where they started.

| Flow | Role | Screens |
| --- | --- | --- |
| 1 · Evaluation cycle — main | Instructor → student → instructor | `A1` `A2` `01a` `01` `01b` `01c` `02a` `02` `03a` `03b` |
| 2 · Create evaluation — secondary | Instructor | `E1` `E2` `E3` `E3b` `E4` `E5` |
| 3 · Verified practice — secondary | Student | `04` `05` `06` `07` |

#### Flow 1 · Evaluation cycle (main)

The instructor signs in and prepares the session before starting it: `A1 → 01a → 01`.
During the presentation the rubric produces a live weighted grade while the quick
notes feed the AI draft (`01 → 01b → 01c`). Publishing returns a delivery
confirmation (`02a`), and only then the student sees the results (`02`).

From the results panel the student reaches the cycle closure (`03a`). The closure
stays locked while the action plan is pending, and the verified practice flow is
the way to complete it. When the verifiable tasks are verified, the closure
unlocks (`03b`) and **Start Presentation 3** returns to the instructor's
preparation screen, closing the cycle.

<img width="900" alt="Flow 1 · Evaluation cycle" src="./assets/navigation-flow.png" />

Two details of this diagram:

- `A2 → 02` is dashed on purpose: a new student account lands on the results panel
  because the student home screen is not part of this delivery.
- Practice enters the cycle twice, from the results panel (`02 → 04`) and from the
  locked closure (`03a → 04`), and returns through the practice result (`07 → 03b`).

#### Flow 2 · Create evaluation (secondary)

The evaluation list is the hub of the instructor's work: `01a` and `02a` both
return to it, and it is where a new evaluation starts. The builder is linear and
keeps a draft at any point: details (`E2`), rubric (`E3`), add criterion (`E3b`),
review and publish (`E4`). Publishing produces `E5`, which offers the three exits
that matter — review what was published, create another, or continue into the live
session (`E5 → 01a`).

<img width="680" alt="Flow 2 · Create evaluation" src="./assets/create-evaluation-flow.png" />

#### Flow 3 · Verified practice (secondary)

The student starts from the plan (`04`), records the rehearsal (`05`), and the AI
analyses the audio (`06`). The result (`07`) reports the five measurements —
duration, pace, pauses, fillers and volume — mapped to the two criteria they can
evidence, *Tono de voz* and *Manejo del tiempo*. Only the tasks the recording can
prove count as verified; *practise looking at the audience* stays self-declared.
The result offers to repeat the practice or to go to the cycle closure (`07 → 03b`).

<img width="520" alt="Flow 3 · Verified practice" src="./assets/verified-practice-flow.png" />

#### Flows left out, and why

Three flows explored in low fidelity were not carried into high fidelity. They are
designed and documented in Figma, in the section *Fuera de alcance · ON, MT, AV*,
but deliberately excluded from the delivery:

| Excluded flow | Screens | Why |
| --- | --- | --- |
| Instructor onboarding with automatic course assignment | `D1`–`D4` | Institutional email validation and course assignment belong to the institution's platform, not to Loop. Access is already covered by `A1`/`A2`. |
| Schedule a review meeting | `R1`–`R4` | Depends on an academic calendar integration that the project does not build. The student's need is served by the action plan and the verified practice. |
| Publish availability | `H1`–`H3` | Only exists to feed the previous flow: without meetings there is nothing to schedule against. |

Cutting them keeps the delivery on the flow that carries the value proposition:
the instructor closes the evaluation faster, and the student leaves with something
to act on.

#### Prototype limitations

Declared on purpose, because the prototype is an interaction model and not a
product:

- The task rows in the action plan still toggle on click, including the verifiable
  ones. Verification is represented by the practice flow, not enforced on the rows.
- There is no role selector: `A1` enters as instructor and `A2` as student.
- `A2 → 02` is the only hard jump left, until the student home screen exists.

---

## 6. Skeleton Phase

### 6.1 Low-Fidelity Wireframes

Low-fidelity wireframes were developed to define the structural skeleton of Loop across the user flows identified in the scope phase. The goal was to distribute information across each screen for both user roles — instructor and student — keeping interaction patterns simple and friction minimal before committing to visual design.

During the skeleton phase six flows were explored:

1. **Access** — login and account creation for both roles.
2. **Live evaluation and feedback loop** — rubric-based scoring during the presentation, AI-assisted feedback drafting, instructor review, student results panel, and action plan confirmation.
3. **Instructor registration with automatic course assignment** — institutional email-based onboarding.
4. **Create evaluation** — rubric builder with criteria, performance levels, and weightings.
5. **Schedule a review meeting** — student-side flow to book a feedback session with the instructor.
6. **Publish availability** — instructor-side flow to define and publish available time slots.

High fidelity kept the flow that carries the value proposition plus two supporting
flows, and left three modules out. Each decision is justified in
[5.1 Navigation Flow](#51-navigation-flow), so the scope reads without opening the
low-fi file:

| Low-fi flow | Delivered in HD |
| --- | --- |
| 1 · Access | Yes, as the entry of the evaluation cycle |
| 2 · Live evaluation and feedback loop | Yes, as the main flow, extended with the verified practice flow |
| 3 · Instructor registration with automatic course assignment | No |
| 4 · Create evaluation | Yes |
| 5 · Schedule a review meeting | No |
| 6 · Publish availability | No |

📁 **[Low-Fi Wireframes — Loop (Figma)](https://www.figma.com/design/m44jvVsws0cxG8fcQMYW4v/UX-PROYECTO?node-id=125-2&p=f&t=2IZgIh1wqaPZKGi5-0)**

📄 **[Low-Fi Wireframes — Loop (PDF)](documents/Low-fi%20wireframes.pdf)**

#### Evaluation cycle · Live evaluation (instructor)

<img width="1920" height="1080" alt="Wireframe — Live Evaluation" src="assets/images/wireframe-live-evaluation.png" />

#### Evaluation cycle · Results panel (student)

<img width="1920" height="1080" alt="Wireframe — Results Panel" src="assets/images/wireframe-results-panel.png" />

#### Create evaluation · Rubric builder (instructor)

<img width="1920" height="1080" alt="Wireframe — Rubric Builder" src="assets/images/wireframe-rubric-builder.png" />

---

*Course: User Experience Design | 2026*

