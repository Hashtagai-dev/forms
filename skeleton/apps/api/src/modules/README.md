# modules/

`forms`, `submissions`, `results`, `files`, `integrations`, `spam` (+ `auth`, `workspaces`). Each
one is described in the Blueprint's `backend/modules/<name>/README.md`.

**Rules:**
- `submissions` is the only public write path.
- It uses `packages/form-schema` for logic and validation.
