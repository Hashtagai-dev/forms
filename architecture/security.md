# Security model

The baseline is in `guides/security.md`. What follows is specific to forms.

## Access (workspace roles)

| Capability | Owner / Admin | Editor | Viewer |
|---|---|---|---|
| Create, edit, publish, delete forms | ✓ | ✓ | — |
| See responses and files | ✓ | ✓ | ✓ (a setting can hide files) |
| Export, delete responses | ✓ | ✓ | — |
| Integrations and webhooks | ✓ | ✓ | — |
| Members, billing | ✓ | — | — |

## Public submissions

- **Spam:**
  - a honeypot field (hidden by CSS; filled → silently accepted and discarded);
  - a minimum time since the form loaded (2 s);
  - a rate limit per IP + form (in memory, no IP stored);
  - **Cloudflare Turnstile** when the form is flagged or the owner enables it.
- **Payload limits:** 256 KB per request; text lengths from the definition.
- **Closed forms** (date, response limit, manual) return `410` with the closed message.
- **Password-protected forms:** the password is checked server-side; a signed cookie per form.
- **Hidden fields** are visible to the respondent in the URL: never put secrets there.

## Data

- **Responses are personal data:** encryption in transit; optional application-level encryption
  of `answers` for sensitive forms (Q7);
- a retention setting per form (delete after N days);
- delete one response on request;
- an export.
- **Files:** a private bucket; type by magic bytes; size limit; ClamAV scan before they can be
  downloaded; signed URLs (5 min) for members.
- **Emails to the respondent** only for an `email` question they filled and the form enables.
- **Webhooks:** signed (HMAC), HTTPS, SSRF-safe delivery.
