# MILKY WAY integrations and release gates

## AI generation gateway
Supabase Edge Function: `creative-generate` (JWT verification enabled).
- Image: fal.ai queue API, model `fal-ai/flux-pro/v1.1`.
- Video: fal.ai queue API, model `fal-ai/kling-video/v3/standard/text-to-video`.
- Voice: ElevenLabs Text-to-Speech, model `eleven_multilingual_v2`.
- Auth is verified against Supabase Auth; project ownership is checked before work is accepted.
- Provider credentials are read only from Supabase Edge Function secrets. Never place them in the static site, GitHub repository, or client-side environment.
- Generation jobs are written server-side. The browser can read only its own job records. An atomic server-side credit reservation applies plan-specific limits over a rolling 24-hour window: Free 3, Creator 10, Studio 40, Enterprise 150. Images cost 1 credit, each configured 5-second video costs 10 credits, and speech costs 1 credit per 500 input characters. These are provisional guardrails pending cost modelling.
- Generated audio and completed Fal image/video outputs are saved to the private `milky-way-assets` bucket and linked to `mw_assets`.

### Required server secrets
Configure these in Supabase Dashboard → Edge Functions → Secrets:
- `FAL_KEY` — fal.ai API key for image and video generation.
- `ELEVENLABS_API_KEY` — ElevenLabs API key.
- `ELEVENLABS_DEFAULT_VOICE_ID` — an ElevenLabs voice ID.
- `MW_ALLOWED_ORIGINS` — comma-separated exact origins, e.g. `https://up-v-spec.github.io,https://milkyway-creative-universe.lovable.app` (set only the domains actually used).

The Edge Function is deployed, but live generation is not considered enabled until the provider secrets are configured and a real job is successfully tested. Provider usage may incur charges. Current published rates: FLUX 1.1 Pro is billed per megapixel; Kling v3 Standard lists $0.084 per generated second with native audio off (the configured default); ElevenLabs is billed by character/plan. The daily guard is not a substitute for provider-side spend limits. Review the provider pricing pages and configure hard spend limits before enabling public access.

## Data access controls
- `mw_projects` and `mw_assets`: authenticated owner-only CRUD policies.
- `mw_jobs`: owner-only SELECT; browser INSERT/UPDATE/DELETE privileges revoked. The server function creates and updates jobs using its server-only secret.
- `mw_usage_events`: owner-only SELECT; client writes revoked. Quota reservation and finalization functions are SECURITY DEFINER with fixed search_path and EXECUTE granted only to service_role.
- `milky-way-assets`: private bucket; object paths must begin with the authenticated user's UUID.
- No service-role or provider secret is present in browser code.

## Billing endpoints
- `paddle-checkout`: JWT required; maps authenticated plan selections to server-side price IDs and creates Paddle draft transactions.
- `paddle-webhook`: public endpoint with raw-body HMAC-SHA256 signature validation, timestamp tolerance, constant-time signature comparison, event idempotency, subscription mirroring and adjustment/refund state recording.
- Billing schema: `mw_billing_customers`, `mw_billing_subscriptions`, `mw_billing_orders`, `mw_billing_webhook_events`, `mw_billing_adjustments`.
- Payment is not active until Paddle Sandbox API key, client token, notification secret and all plan price IDs are added as Edge Function secrets and end-to-end tests pass.

## Open-source editor candidates (license review required before vendoring)
- Video timeline: [Vikado](https://github.com/koneb71/vikado), MIT; multi-track timeline, effects, keyframes and MP4 export. It is a separate local-first app and has not yet been vendored or connected to MILKY WAY project storage.
- Alternative video engine: [FreeCut](https://github.com/DwareLab/freecut-videoeditor), MIT; WebCodecs/OPFS local editing, multitrack and export. Its live demo is independently hosted.
- Image editing SDK: [Editx](https://github.com/amrelbialy/editx), MIT; crop, adjust, filters, annotate, export, undo/redo. Its SDK needs a proper package build and integration test before replacing the current image editor.
- Landing-page builder: [GrapesJS](https://github.com/GrapesJS/grapesjs), open-source framework already used by MILKY WAY.

Do not embed a third-party demo and describe it as a first-party integrated editor. A real integration needs dependency pinning, license/NOTICE retention, accessibility/mobile checks, project serialization, import/export round trips, security review and CI tests.

## Portfolio publishing and custom domains
The current portfolio builder creates editable project content. Public publishing, abuse controls, page sanitization, DNS verification, TLS and custom-domain routing are release-gated. Do not expose user-authored HTML as public executable content before implementing sanitization and isolated rendering.

## Security findings that remain in the shared Supabase project
The Supabase project is shared with another application. MILKY WAY-specific table/storage grants and RLS policies were tightened without changing that application's tables.
- `handle_new_user()`: direct EXECUTE grants revoked; its Auth trigger remains.
- `persist_scan_with_results(...)`: anonymous/public EXECUTE revoked; authenticated EXECUTE retained because the other application may depend on it.
- Remaining warning: authenticated callers can execute that SECURITY DEFINER RPC. Review its parameters and authorization with the owning application before changing it.
- Leaked-password protection is still disabled in Auth settings and must be enabled in the Supabase dashboard.
- Performance advisor findings on existing non-MILKY-WAY RLS policies remain untouched.

## Release checklist
1. Set provider secrets and provider spend caps.
2. Run authenticated image, video and audio test jobs; confirm private asset save/open/delete.
3. Run cross-user isolation tests for projects, assets, storage objects and jobs.
4. Integrate and test the editor SDKs in a buildable application shell.
5. Implement sanitized public portfolio publishing, slug routing, custom-domain DNS/TLS and takedown controls.
6. Enable leaked-password protection and review remaining shared-project security warnings.
7. Run dependency scanning, secret scanning, CSP checks, OWASP tests and a professional penetration test before production launch.
