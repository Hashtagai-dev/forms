# Screens

Every screen lists its components (`guides/components.md`) and its states. The public form is in
`form-renderer.md`.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/forms` | `FormsToolbar` (search, status filter, New form), `FormGrid` → `FormCard` (title, `StatusBadge`, responses count, completion rate, updated), `TemplatePicker` (dialog) | Skeleton cards | `EmptyState` "Create your first form" + templates | Region error |
| `/forms/:id/edit` | `BuilderTopBar` (title, `SaveIndicator`, `PreviewButton`, `PublishButton`), `BuilderTabs` (Questions · Logic · Design · Settings), `QuestionList` → `QuestionCard` (drag handle, type icon, title, required badge, menu), `AddQuestionMenu`, `QuestionEditor` (common fields + `TypeSettings` from a registry), `PreviewPane` (live, desktop/mobile toggle) | Skeleton builder | New form: one empty question + hint | `LOGIC_INVALID` problems listed; affected cards outlined |
| Logic tab | `LogicRuleList` → `LogicRuleCard` (`ConditionRow` ×n, match all/any, `JumpToSelect`), `AddRuleButton` | — | "Show different questions based on answers" | Inline rule errors |
| Design tab | `ThemePicker` (presets), `ColorFields`, `FontSelect`, `LogoUpload`, `LayoutToggle` (one at a time / one page) | — | — | — |
| `/forms/:id/share` | `LinkBox` (copy), `EmbedTabs` (inline, popup, slider, full page) with `EmbedCode`, `QrCode`, `HiddenFieldsHelp` | — | Unpublished: "Publish to share" | — |
| `/forms/:id/results` | `ResultsTabs` (Summary · Responses · Drop-off), `DateRangeFilter`, `VersionFilter`, `FunnelKpis` (views, starts, completions, rate, avg time), `QuestionSummaryCard` per question (chart by type), `ResponsesTable` → `ResponseDrawer`, `DropoffChart`, `ExportButton` | Skeleton cards/rows | "No responses yet. Share your form" + share link | Region error per card |
| `/forms/:id/integrations` | `IntegrationList` → `IntegrationCard` (toggle, configure), `WebhookDialog`, `DeliveryLog` | Skeleton | "Send responses to your tools" | Delivery errors listed |
