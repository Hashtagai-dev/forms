# submissions module

**Owns:** the public write path. See `decisions/003-responses.md`.

**Submit:**
1. Load the response + its version (cached).
2. Check the resume token.
3. Form open? (`close_at`, `max_responses` with a row lock, `status`).
4. `visiblePath(order, logic, answers)`.
5. `validateAnswers(questions, visible, answers)` → `422` with per-question errors.
6. Store `answers` (only the visible), `path`, `completed_at`, `duration_s`.
7. Enqueue the integrations.

**Spam** (`spam` module) runs on create: honeypot, timing, rate limit, optional Turnstile token.
