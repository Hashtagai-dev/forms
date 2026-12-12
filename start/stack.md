# Stack: what can be used, and when

## Default: Angular + NestJS + PostgreSQL

| Part | Choice | Notes |
|---|---|---|
| Builder | **Angular 20+**: standalone, zoneless, signals; `@angular/cdk/drag-drop` for reordering | |
| Public forms | **Angular SSR** app with a tiny bundle, or **Astro** pages with an island | Must load fast on phones |
| Shared logic | `packages/form-schema` (TypeScript + Zod): types, validation, logic | Used by builder, renderer and API |
| API | **NestJS** | |
| DB | **PostgreSQL 16**: definitions and answers as JSONB | |
| Files | S3 / R2 / MinIO with signed uploads; ClamAV scan | |
| Spam | Honeypot + timing + rate limits; **Cloudflare Turnstile** or hCaptcha when needed | |
| Jobs | **pg-boss** | |

## Track B: Next.js

Next.js 15+ for the builder and the public forms (what Formbricks and HeyForm-style apps use),
React DnD (`@dnd-kit`), server actions for submit. Keep `form-schema` shared.

## Other languages

| Language | Notes |
|---|---|
| Python / Django | Strong for admin-heavy forms; keep the JSON definition approach |
| Laravel (PHP) | Livewire for the builder |
| Ruby on Rails | Hotwire builder |

## Not recommended

| Option | Why |
|---|---|
| One SQL column per question | Every form edit becomes a migration |
| Validation only in the browser | Anyone can post anything |
| Editing the live form in place | Old responses lose their meaning |
| reCAPTCHA v2 checkboxes on every form | Hurts completion; use invisible checks first |
