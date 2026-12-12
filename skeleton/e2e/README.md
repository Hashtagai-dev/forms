# e2e/

Playwright against a seeded stack.

**Journeys:**
- build a form with 4 questions and a logic jump → publish → answer it on a phone → the response appears in results;
- abandon a form half-way → appears as a partial response and in drop-off;
- edit and republish the form → old responses still show their original questions;
- embed as popup on a test page → submit → webhook received;
- export responses as CSV → columns match questions.
