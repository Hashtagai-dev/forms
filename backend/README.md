# backend/

**Read when:** building the API, the public submit path or the worker.

```
apps/api/src/modules/
├── forms/          draft, publish (checkRules + definition validation), versions, settings
├── submissions/    public: create, partial save, submit (replay logic + validate), uploads
├── results/        summary per question type, drop-off, responses table, exports
├── files/          signed uploads, scan status, signed downloads
├── integrations/   webhook, email, Slack, Google Sheets (worker deliveries)
└── spam/           honeypot, timing, rate limit, Turnstile verification
packages/form-schema/   questions.ts, logic.ts (shared with the builder and renderer)
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/forms/examples/questions.ts` | Question types → answer validation for the visible path; hidden answers dropped |
| `modules/forms/examples/logic.ts` | Forward jumps: next question, path replay, rule checks |
| `../data/schema.sql` → `question_reach` | Drop-off per question from response paths |
