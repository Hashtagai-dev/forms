# <Product name>

<One sentence: who builds forms here and who answers them.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/web` | Builder, results, settings |
| `apps/forms` | The public form and embed script |
| `apps/api` | Builder API, submit API, results |
| `apps/worker` | Notifications, webhooks, integrations, exports |
| `packages/form-schema` | Question types, validation and logic, shared |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- Published forms are immutable versions; responses point to one.
- Server validates with the same definition and replayed logic.
- Jumps only forward.
- Every public form has spam protection.
- Pages compose components. Every screen has loading, empty, error and content states.
