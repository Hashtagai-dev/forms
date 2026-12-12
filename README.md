# Blueprint: forms

A tool to build forms and surveys and collect answers:
- a **builder** with drag-and-drop questions: text, email, number, choices, rating, NPS, date,
  file upload, statements;
- **branching logic** ("if No, skip to…"), hidden fields from the URL (`?source=ads`);
- **two layouts:** one question at a time (Typeform style) or all on one page;
- **themes** (colours, fonts, logo), a custom thank-you screen and redirect;
- **share** by link, **embed** (inline, popup, slider), QR code;
- **partial responses**, file uploads, **spam protection**, response limits and close dates;
- **results:** a summary with charts per question, views → starts → completions with drop-off,
  a responses table, CSV export;
- **webhooks** and integrations (email notifications, Slack, Google Sheets).

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new form builder** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| Question types and answer validation | `architecture/decisions/001-form-definition.md` → `backend/modules/forms/examples/questions.ts` |
| Branching logic | `architecture/decisions/002-logic.md` → `backend/modules/forms/examples/logic.ts` |
| Collecting responses, partials, spam | `architecture/decisions/003-responses.md` |
| Results and drop-off | `backend/modules/results/` |
| The public form and embeds | `frontend/form-renderer.md` |
| A new question type | skill `add-question-type` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
forms/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **A form's definition (questions + logic + theme) is versioned.** Publishing creates an immutable version; every response points to the version it answered.
2. **The server validates answers with the same definition** the renderer used, only for the questions on the respondent's path (logic replayed on the server).
3. **Logic jumps only go forward**, so every form ends; the editor rejects backward jumps and references to later questions.
4. **Responses are personal data:** encrypted transport, access by role, retention settings, export and deletion on request.
5. **The public form is fast and accessible:** server-rendered, works on phones, keyboard-only, screen-reader labels, no layout shift.
6. **Spam protection on every public form** (honeypot + timing + rate limit; CAPTCHA when abused).
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.
