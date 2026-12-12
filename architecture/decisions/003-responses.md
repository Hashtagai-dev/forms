# 003: Responses: partial saves, then submit

**Status:** accepted

- **Create on the first answer** (not on view), so views ≠ starts. Views are counted in
  `form_daily_stats` without personal data.
- **Partial saves** on each step (debounced for one-page forms). The `resume_token` (random,
  stored hashed) authorizes PATCHes for that response only; it lives in sessionStorage.
- **Submit:** replay the logic + validate → `completed_at`, `duration_s`, `path`. A response
  that never completes stays `in_progress` and is shown as "Partial" (setting: include partials
  in results or not).
- **Idempotent submit:** a second submit of a completed response returns 200 with the same
  result.
- **Response limits:** `max_responses` checked with `SELECT … FOR UPDATE` on the form row at
  submit; exceeding → the form closes automatically.
- **Meta stored:** hidden fields, UTM parameters, the device type, the language, the version,
  the duration. **No IP**.
