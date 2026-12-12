# features/

| Folder | Routes | Owns |
|---|---|---|
| `forms/` | `/forms` | Forms list, create from template |
| `builder/` | `/forms/:id/edit` | Questions, logic, design, settings |
| `share/` | `/forms/:id/share` | Link, embed codes, QR |
| `results/` | `/forms/:id/results` | Summary, responses table, drop-off |
| `integrations/` | `/forms/:id/integrations` | Webhooks, email, Slack, Sheets |
| `settings/` | `/settings/*` | Workspace, members, billing |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.
