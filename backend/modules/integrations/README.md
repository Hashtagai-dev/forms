# integrations module

**Owns:** `integrations`, `integration_deliveries`.

- **On completion:** insert one delivery per enabled integration (unique per response) → a job per delivery.
- **Webhook:** a signed POST with `{ formId, responseId, completedAt, answers: [{ questionId, title, type, value, label }] }`.
- **Email:** a notification to the form's recipients (a summary + link), optional copy to the respondent.
- **Slack:** an incoming webhook URL with a compact message.
- **Google Sheets:** OAuth; append a row; add new columns when questions are added.
- Retries with backoff for 24 h; a delivery log in the UI; "Resend".
