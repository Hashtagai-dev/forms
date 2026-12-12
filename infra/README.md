# infra/

General rules are in `guides/deploy.md`.

| Process | Notes |
|---|---|
| `web` | The builder SPA |
| `forms` | Public forms (SSR) behind a CDN; cache the published definition per version (immutable) |
| `api` | Builder API + public submit API (rate limits on `/f/*`) |
| `worker` | Notifications, integrations, exports, file scans (with a `clamav` sidecar), retention |

- **Local:** `docker compose` with `postgres:16`, `minio`, `mailpit` and `clamav`.
- **Custom domains for forms** (optional): the same on-demand TLS approach as
  `#link-shortener`.
- **Metrics:**
  - submit p95;
  - 422 rate (validation errors);
  - spam blocked;
  - integration failures;
  - export duration.
