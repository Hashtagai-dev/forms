# 001: The form definition is JSON, shared by builder, renderer and API

**Status:** accepted

- `packages/form-schema` exports:
  - the `Question` union and per-type answer schemas (`examples/questions.ts`);
  - `LogicRule` and `visiblePath` / `nextQuestion` / `checkRules` (`examples/logic.ts`);
  - `Definition` (Zod) to validate the whole definition on save.
- **Question ids are stable** random ids (`q_7fk2`), never positions. Choice options also have
  ids, so renaming an option doesn't break results.
- **Versions:** `form_versions(form_id, number, definition)`. Publishing copies the draft;
  responses store `version_id`.
- **Results across versions:** questions are matched by id; a question deleted in a newer
  version still shows for older responses (with "removed in v3").
- **Recall and variables:** `{{q_name}}` in later titles inserts an earlier answer (escaped
  text only). Hidden fields are referenced the same way (`{{hidden.source}}`).
- **Endings:** a list of thank-you screens; logic can jump to a specific ending (`jumpTo:
  'end:ending_id'`).
