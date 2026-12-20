# MILKY WAY

A mobile-first creative workspace for managing projects and private media assets, editing images in the browser, building landing pages and portfolios, and accessing server-side AI generation.

## Working now
- Supabase email/password authentication.
- Owner-scoped projects with Row Level Security.
- Private Storage bucket `milky-way-assets` with per-user object paths and MIME/size restrictions.
- Private asset library: upload, signed preview links, and deletion.
- Browser image adjustments with PNG export and save-to-library.
- GrapesJS landing-page and portfolio starter builder with project save/reopen and HTML export.
- 20-language selector with RTL support for Arabic, Urdu and Persian.
- Distinctive black/emerald identity, transparent vector mark, modern Arabic/Latin fonts and CSS 3D orbit effects.
- Supabase Edge Function `creative-generate` deployed with JWT verification, user ownership checks, server-side provider secrets, daily job guard and private output storage for supported providers.
- GitHub Actions validates inline JavaScript and deploys GitHub Pages.

## AI provider connections
The server adapter supports:
- Images: fal.ai FLUX Pro.
- Video generation: fal.ai Kling v3 Standard queue.
- Voice: ElevenLabs multilingual text-to-speech.

**Live generation requires provider credentials.** Set `FAL_KEY`, `ELEVENLABS_API_KEY`, `ELEVENLABS_DEFAULT_VOICE_ID`, and the exact `MW_ALLOWED_ORIGINS` in Supabase Edge Function Secrets. These credentials are not present in this repository and must never be added to browser code. Test provider jobs and billing limits before enabling generation to end users.

## Not production-complete
- Full multi-track video editor and rendering integration.
- Professional layer-based image editor SDK integration.
- Public portfolio publishing, verified custom domains and TLS routing.
- Complete human-reviewed translations across every page and every error state.
- Billing, usage metering and abuse/fraud controls.
- Independent penetration testing and final security sign-off.

See [INTEGRATIONS_AND_SECURITY.md](INTEGRATIONS_AND_SECURITY.md) for setup, security boundaries, open-source candidates and release checklist.

## Backend and security
- Supabase project is shared with an existing separate application. MILKY WAY tables use the `mw_` prefix.
- RLS and owner policies are enabled on MILKY WAY tables.
- Browser privileges on `mw_jobs` are read-only; the Edge Function creates and updates jobs server-side.
- The storage bucket is private; service-role and provider secrets are server-side only.
- Existing shared-project warnings are documented. Do not modify the other application's data or functions without an impact review.

## Deployment
GitHub Pages source must be set to GitHub Actions. Follow [INTEGRATIONS_AND_SECURITY.md](INTEGRATIONS_AND_SECURITY.md) before enabling public AI usage.

## Payments
A dedicated MILKY WAY billing schema with owner-only read policies is deployed. Paddle Billing is the recommended Merchant of Record for an Algeria-based software seller, subject to Paddle onboarding approval. Checkout and live payments are deliberately disabled until account credentials, price IDs, verified webhook processing and sandbox lifecycle tests are complete. See [BILLING_AND_WHITE_LABEL.md](BILLING_AND_WHITE_LABEL.md).
