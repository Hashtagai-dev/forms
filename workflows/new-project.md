# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Builder with 5 question types + publish + public form (one page) + responses table.
   2. One-question-at-a-time layout + design themes.
   3. Logic jumps + hidden fields.
   4. Partial responses + drop-off analytics.
   5. File uploads + spam protection.
   6. Share: embeds (inline, popup) + QR.
   7. Notifications, webhooks, integrations.
   8. Templates, close dates, response limits, quizzes (optional).
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.
