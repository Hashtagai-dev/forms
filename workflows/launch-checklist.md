# Launch checklist

- [ ] A response to an old version still shows correctly after the form is edited and republished (tested).
- [ ] Server rejects answers that skip required visible questions and drops answers to hidden ones (tested).
- [ ] Public form: Lighthouse accessibility 100, works with keyboard only and a screen reader.
- [ ] Spam test: a bot posting directly to the API is blocked; a fast human still passes.
- [ ] Files: type and size enforced server-side, scanned, private URLs only.
- [ ] Delete a response and export all responses work; retention job runs.
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.
