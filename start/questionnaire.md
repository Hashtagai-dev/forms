# Questionnaire: ask before building

**How to use it:**
- Ask in **one message**, in the person's language. The questions are written for people who
  have never programmed.
- Skip what the request already answers.
- ★ marks the default.
- Record the answers in `specs/000-foundation/spec.md`.

---

**1. Who will create forms?**
- a) ★ Our team (internal tool)
- b) Our customers (a product we sell)

→ b: workspaces, plans by responses per month (`#saas-starter`).

**2. What kind of forms, mostly?**
- a) ★ Surveys and feedback (NPS, satisfaction)
- b) Lead capture and contact forms
- c) Applications and registrations (long forms with files)
- d) Quizzes with scores

**3. How should forms look?**
- a) ★ One question at a time (like Typeform)
- b) All questions on one page (classic)
- c) Both, chosen per form

**4. Where will forms appear?**
- ★ A link people open
- Inside our website (embedded)
- As a pop-up on our website
- Inside our app, shown to logged-in users (in-app surveys)

→ In-app surveys: a JS SDK with targeting (Formbricks style).

**5. Do people upload files in the forms?**
- a) Yes
- b) ★ No

**6. What should happen when someone answers?** (choose)
- ★ Email to us
- Send to Slack
- Add to a Google Sheet
- Send to our system (webhook)
- Email a copy to the person

**7. Are the answers sensitive?** (health, money, ID documents)
- a) Yes
- b) ★ No

→ a: encryption at rest for answers, shorter retention, stricter access, data processing
agreement.
