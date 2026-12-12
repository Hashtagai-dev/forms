# 002: Logic as forward jumps evaluated on both sides

**Status:** accepted

- **Rules:** `{ fromQuestionId, when: { match: all|any, conditions[] }, jumpTo }`, evaluated
  after `fromQuestionId` is answered. The first matching rule wins; otherwise the next question.
- **Forward only:** the editor (`checkRules`) rejects:
  - jumps to an earlier question;
  - conditions on later questions;
  - references to deleted questions (shown as errors on the rule, blocking publish).
- **Client:** `nextQuestion` decides the next screen instantly (no network).
- **Server:** `visiblePath` replays the path from the submitted answers. Only these questions
  are validated and stored; answers to other questions are dropped (they may come from a
  respondent who went back and changed an earlier answer).
- **Back button:** the renderer keeps the history stack of the path. Changing an earlier answer
  recomputes the path forward.
- **Not in v1:** calculated variables and scores (quizzes). Add them as `variables` with
  `add`/`subtract` actions per rule when needed, evaluated the same way on both sides.
