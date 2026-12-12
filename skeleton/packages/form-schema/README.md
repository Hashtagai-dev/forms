# packages/form-schema

The form definition shared by the builder, the public renderer and the API. From the Blueprint's
`backend/modules/forms/examples/`.

- `questions.ts`: the `Question` union, answer schemas, `validateAnswers`.
- `logic.ts`: `LogicRule`, `evaluate`, `nextQuestion`, `visiblePath`, `checkRules`.
- `definition.ts`: the Zod schema of a whole definition (questions, logic, hidden fields,
  endings, theme).

**Rules:**
- No framework imports (it runs in the browser and Node).
- Every change has unit tests.
- Breaking changes need a migration of the stored drafts.
