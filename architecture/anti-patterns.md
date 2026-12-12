# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Editing the published form in place | Old answers point to changed or deleted questions | Draft + immutable versions |
| Answers keyed by question position | Reordering scrambles results | Stable question ids |
| Trusting the client's "visible questions" | Required questions skipped by tampering | Replay the logic on the server |
| Backward logic jumps | Infinite loops | Only forward jumps (`checkRules`) |
| Losing answers when the tab reloads | Frustration and abandonment | Partial saves + a resume token |
| Labels in placeholders only | Inaccessible, disappear on typing | A visible `<label>` per input |
| Integrations called during submit | A slow Sheet makes submit slow or fail | Queue + retries + a delivery log |
| Public file URLs | Leaked documents | Private bucket + short signed URLs for members |
| One giant `BuilderPage` | Unreadable | `BuilderPage` composes `QuestionList` → `QuestionCard`, `QuestionEditor` (per-type settings components from a registry), `LogicEditor`, `DesignPanel`, `PreviewPane` |
| A spinner covering the whole form between questions | Feels slow | Instant next question (logic runs locally); saves happen in the background |
