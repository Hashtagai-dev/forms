# apps/forms

The public form renderer (SSR) and the embed script. Component tree and behaviour: the
Blueprint's `frontend/form-renderer.md`.

- **Small bundle:** only the question components the form uses are loaded.
- **Logic and validation** come from `packages/form-schema`. Never re-implement them here.
- `embed.js` is built separately (< 5 KB).
