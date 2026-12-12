# features/builder

The form builder.

```
builder/
├── builder.routes.ts
├── builder.store.ts          draft definition (signals), selection, undo, autosave, problems
├── pages/builder-page/
└── components/
    ├── builder-top-bar/  save-indicator/  publish-button/  builder-tabs/
    ├── question-list/  question-card/  add-question-menu/
    ├── question-editor/  type-settings/ (one folder per type, registered by type)
    ├── logic-rule-list/  logic-rule-card/  condition-row/  jump-to-select/
    ├── design-panel/  theme-picker/  color-fields/
    └── preview-pane/          renders apps/forms components in an iframe
```

**Rules:**
- Every change goes through the store, so autosave, undo and `checkRules` stay in sync.
