# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+: builder, results, settings
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/
│   │       └── features/        auth, forms (list), builder, results, share, integrations, settings
│   ├── forms/                   public form renderer (SSR, tiny), embeds script
│   ├── api/                     NestJS: builder API, public submit API, results
│   └── worker/                  notifications, webhooks, integrations, file scans, exports
├── packages/
│   ├── form-schema/             question types, validation, logic (shared by builder, renderer, API)
│   ├── shared/
│   └── db/
├── e2e/
├── infra/
└── specs/
```
