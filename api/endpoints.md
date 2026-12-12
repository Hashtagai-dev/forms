# Endpoints

## Builder API (`/api/v1/w/:ws`, session)

| Method & path | Notes |
|---|---|
| `GET /forms?q=&status=` · `POST /forms` (`{ title, templateId? }`) · `DELETE /forms/:id` | |
| `GET /forms/:id` | Draft definition + settings + published version info |
| `PUT /forms/:id/draft` | `{ definition, baseUpdatedAt }` → `409 DRAFT_CONFLICT`; validates the definition shape |
| `POST /forms/:id/publish` | `checkRules` + definition validation → a new version; `422 LOGIC_INVALID` with problems |
| `PATCH /forms/:id/settings` | Layout, close date, limit, password, notifications, retention |
| `POST /forms/:id/close` · `/reopen` | |
| `GET /forms/:id/versions` | |

## Results

| Method & path | Notes |
|---|---|
| `GET /forms/:id/summary?from=&to=&version=&includePartial=` | Per question: counts per option, averages, NPS score, latest text answers; views, starts, completions, completion rate, average time |
| `GET /forms/:id/dropoff?version=` | `question_reach` rows |
| `GET /forms/:id/responses?cursor=&status=&q=` | Table rows; `q` searches text answers |
| `GET /responses/:id` · `DELETE /responses/:id` | |
| `POST /forms/:id/export` | CSV job → download link (email when large) |
| `GET /responses/:id/files/:fileId` | 302 to a 5-min signed URL, only when the scan is clean |

## Public submit API (`/f`)

| Method & path | Notes |
|---|---|
| `GET /f/:slug` | SSR page (or JSON for embeds: the published definition + theme). Counts a view |
| `POST /f/:slug/responses` | `{ answers, hidden, meta, honeypot, startedAt }` → `{ responseId, resumeToken }`. `410 FORM_CLOSED` |
| `PATCH /f/:slug/responses/:id` | `X-Resume-Token`; partial answers |
| `POST /f/:slug/responses/:id/submit` | Replays the logic, validates → `200` or `422 { errors: [{ questionId, message }] }` |
| `POST /f/:slug/uploads` | Signed upload for a file question (type/size from the definition) |

## Error codes the UI must handle

`DRAFT_CONFLICT`, `LOGIC_INVALID`, `FORM_CLOSED`, `RESPONSE_LIMIT_REACHED`,
`PASSWORD_REQUIRED`, `VALIDATION` (per question), `FILE_TYPE_NOT_ALLOWED`, `FILE_TOO_LARGE`,
`SPAM_SUSPECTED` (shows a challenge).
