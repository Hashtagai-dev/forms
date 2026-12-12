# Overview

```
 builder ──► draft definition (questions, logic, theme, settings) ──publish──► form_versions (immutable)
 respondent ──► public form (SSR) ──► start → answers per step (partial) → submit
                     │                    │
                     │                    └─► POST /f/:id/responses (validate with the version + replayed logic)
                     └── view counted                                   │
                                     responses (+ files) ──► worker: notify · webhooks · Sheets · Slack
 results ◄── summary per question · drop-off funnel · responses table · CSV
```

## Concepts

| Concept | Meaning |
|---|---|
| **Form** | A named form with a draft definition, settings (close date, limit) and a published version |
| **Definition** | `{ questions[], logic[], hiddenFields[], theme, endings[] }` (`examples/questions.ts`, `examples/logic.ts`) |
| **Version** | An immutable published definition |
| **Response** | One respondent's answers to one version: `in_progress` or `completed`, the path seen, the meta (hidden fields, UTM, device, duration) |
| **Ending** | A thank-you screen (or redirect), possibly chosen by logic |

## Response lifecycle (`decisions/003`)

1. **Open the form:** record a `view` (a counter, no personal data).
2. **First answer:** `POST /f/:formId/responses` → creates the response (`in_progress`) and
   returns a resume token (stored in sessionStorage so a refresh continues).
3. **Each step:** `PATCH /f/:formId/responses/:id` with the new answers (partial saves).
4. **Submit:**
   - replay `visiblePath` with the answers;
   - `validateAnswers` for the visible questions;
   - set `completed`;
   - enqueue the integrations.
