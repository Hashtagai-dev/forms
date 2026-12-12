# spam module

**Owns:** abuse protection for public forms.

- **Honeypot:** a hidden `website` field; filled → respond 200 and discard.
- **Timing:** `startedAt` (signed by the server when the form was rendered) at least 2 s before create.
- **Rate limit:** per IP + form in memory/Redis (no IP stored): 10 creates per minute.
- **Turnstile:** verify the token server-side when the form setting is on, or automatically after an abuse spike.
