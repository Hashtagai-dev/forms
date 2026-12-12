# The public form

```
FormPage                   SSR; loads the published version + theme; applies CSS variables from the theme
├── FormProgress           a bar (one-at-a-time) or nothing (one page)
├── QuestionScreen         one-at-a-time: shows one question; Enter = OK; ↑/↓ moves; animated transition (reduced-motion aware)
│   └── QuestionField      picks the component by type from a registry:
│       ShortTextInput  LongTextInput  EmailInput  NumberInput  ChoiceList (keyboard letters A/B/C)
│       MultiChoiceList  RatingScale  NpsScale  DateInput  FileDropzone  Statement
├── OnePageForm            classic layout: all visible questions, sections, one Submit
├── FieldError             under the field, linked with aria-describedby
├── NavButtons             Back / OK / Submit
└── EndingScreen           the thank-you message (with recall) or redirect
```

**Behaviour:**
- `nextQuestion` (from `form-schema`) runs locally; the next question shows instantly.
- **Partial saves** run in the background (no spinner); a failed save retries and only shows "Not
  saved, retrying" after 3 failures.
- **Submit** shows a button spinner; validation errors from the server jump to the first invalid
  question.
- **Hidden fields** are read once from the URL and sent with the response.
- **Accessibility:**
  - every question is a `<fieldset>` with a `<legend>` (the title) or a `<label>`;
  - required fields are marked in text;
  - errors are announced (`aria-live`);
  - focus moves to the new question's input;
  - the whole form works with the keyboard only;
  - colour contrast is checked on the theme (warn in the Design tab).

**Embeds** (`apps/forms/embed.js`, < 5 KB):
- `data-form="slug" data-mode="inline|popup|slider"`;
- an iframe with auto height (`postMessage` with an origin check);
- the popup has a focus trap and closes with Esc;
- events (`form:submitted`) are posted to the host page.
