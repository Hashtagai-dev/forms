# results module

**Owns:** read models for the results.

- **Summary per question type:**
  - choices: counts and % per option (the "Other" answers listed);
  - rating: the average + distribution;
  - NPS: promoters (9–10), passives (7–8), detractors (0–6), score = %P − %D;
  - text: the latest 50 + search;
  - number: min / avg / median / max;
  - date: a histogram by month.
- **Funnel:** views (`form_daily_stats`) → starts (responses) → completed. Drop-off per question from `question_reach` (in `data/schema.sql`).
- **Exports:** CSV with one column per question id (header = the title of the latest version that had it), choice labels resolved, hidden fields and meta columns, UTF-8 with BOM for Excel.
