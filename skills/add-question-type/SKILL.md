---
name: add-question-type
description: Add a new question type to the form builder (e.g. matrix/grid, ranking, signature, phone number, address, slider, payment) - shared definition and answer validation, builder settings, respondent component, results summary, CSV export, logic operators, tests.
---

# Add a question type

1. **Definition** in `packages/form-schema/questions.ts`: add the variant to `Question` with its
   settings, and its `answerSchema` (Zod). Think about what an empty answer is.
2. **Logic:** which operators make sense (`equals`, `includes`, `greater_than`…)? Extend
   `evaluate` if the answer shape is new.
3. **Builder:** a `TypeSettings` component (e.g. `RankingSettings`) registered by type; the
   icon and label in `AddQuestionMenu`.
4. **Respondent:** a field component registered in `QuestionField`:
   - accessible (fieldset/legend, keyboard, focus);
   - mobile-friendly;
   - emits the answer in the schema's shape.
5. **Results:** a `QuestionSummaryCard` variant (chart or list) and the CSV formatting (one
   column, or several for matrix types).
6. **Integrations:** the human-readable `label` for the webhook/Sheets payloads.
7. **Tests:**
   - schema (valid, invalid, empty, required);
   - logic operators;
   - component (keyboard and screen-reader labels);
   - summary + CSV round-trip.
