# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `responses.notify (email to owner)`
- `webhooks.deliver`
- `integrations.sync (Sheets, Slack)`
- `files.scan`
- `exports.csv`
- `responses.retention`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.
