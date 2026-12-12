# Data model

```
workspaces 1─* forms 1─* form_versions 1─* responses 1─* response_files ─► files
forms 1─* form_daily_stats (views/starts/completions per day)
forms 1─* integrations 1─* integration_deliveries
```

| Entity | Key fields | Rules |
|---|---|---|
| **forms** | `workspace_id`, `title`, `draft_definition` jsonb, `draft_updated_at`, `published_version_id`, `status` draft/live/closed, `close_at`, `max_responses`, `settings` (layout, password hash, notify, retention_days, include partials) | |
| **form_versions** | `form_id`, `number`, `definition` jsonb, `published_at`, `published_by` | Immutable; `(form_id, number)` unique |
| **responses** | `form_id`, `version_id`, `status`, `answers` jsonb, `path` text[], `hidden` jsonb, `meta` jsonb, `resume_token_hash`, `started_at`, `updated_at`, `completed_at`, `duration_s` | |
| **form_daily_stats** | `form_id`, `day`, `views` | Starts and completions are counted from `responses` |
| **files** / **response_files** | uploads attached to a response question | |
| **integrations** | `form_id`, `type` webhook/email/slack/sheets, `config` (secrets encrypted), `enabled` | |
| **integration_deliveries** | `integration_id`, `response_id`, `status`, `attempts`, `last_error` | |
