---
name: form-from-description
description: Turn a plain-language request ("a customer feedback survey with NPS and a follow-up for unhappy customers") into a valid form definition JSON with questions, options, logic and endings, checked with the form-schema validators.
---

# Build a form definition from a description

1. **Clarify** only what blocks the form:
   - who answers;
   - what decision the answers will drive;
   - anonymous or with email;
   - length (aim for < 3 minutes).
2. **Draft the questions:**
   - one idea per question;
   - neutral wording;
   - choice options that are exhaustive and don't overlap (add "Other" when unsure);
   - stable ids (`q_` + a short random string, options `o_`…);
   - only necessary required questions.
3. **Logic:** add forward jumps for follow-ups (e.g. NPS ≤ 6 → "What could we do better?");
   run `checkRules`.
4. **Endings:** a thank-you text; a different ending per branch when useful.
5. **Validate:**
   - parse with the `Definition` schema;
   - simulate 3 respondent paths with `visiblePath` and list them for the person.
6. **Deliver** the JSON (importable in the builder) and a readable preview of the questions and
   the paths.
