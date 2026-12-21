# MILKY WAY

A mobile-first creative workspace for image, video, audio and web creation, with private projects and media storage.

## Implemented capabilities

- Supabase email/password authentication with confirmation resend, password recovery completion, user-owned projects protected by Row Level Security, and localized authentication controls across 20 supported locales. Public email delivery still requires verified custom SMTP and a correct Auth redirect allow-list.
- Private media library for uploading, previewing, opening and deleting user-owned assets.
- Browser image editor with brightness, contrast and saturation adjustments, PNG export, and save-to-library support.
- Image layer stack with opacity, layer ordering and a mask-painting brush. Advanced transform and professional retouching tools are not yet complete.
- Audio Studio with local microphone capture, microphone stream cleanup, multi-track playback, persistent per-track gain settings, master volume and WebM recording/export, subject to browser Web Audio and MediaRecorder support.
- Video Studio with local clip import, ordered clip queue, reorder/remove controls, trim/export and selectable color effects. Export currently processes the first clip only; the queue is not a rendered nonlinear multi-track timeline and transition controls do not perform compositing.
- Creator, product and agency starter templates in the visual website builder.
- GrapesJS landing-page and portfolio builder with reusable blocks, project save/reopen and standalone HTML export.
- AI generation routed through the authenticated Supabase Edge Function `creative-generate`: FLUX image, Kling video and ElevenLabs speech. Actual generation requires configured provider secrets, provider account availability and quota.
- Paddle checkout and webhook Edge Functions are deployed; paid-plan activation must be verified with a real sandbox transaction and signed webhook before being treated as production-ready.
- PWA manifest and service worker for Android installation (shell cache v12).

## Current limitations

- Video editing is a local clip organizer and trim/effects export utility, not a full nonlinear editor. Multi-track compositing, transitions, titles and timeline audio mixing are not implemented.
- Audio recording and mixing run locally in the browser; this is not a cloud mastering service. Device/browser support and available memory affect results.
- Image editing has basic adjustments, layers and mask painting; advanced move/scale/rotate transforms, healing, selections and professional retouching remain incomplete.
- Custom-domain provisioning, DNS and TLS automation are not implemented by the GitHub Pages deployment.
- The supplied MP4 background has not been deployed as a site asset. The current ambient background is CSS animation, with reduced-motion support.
- Browser FFmpeg can be memory-intensive on mobile. Use short clips until target Android devices have been tested.
- Android/Chrome device testing and a full backend capacity benchmark remain outstanding.

## Provider prerequisites

AI generation requires server-side Supabase secrets. The current integration expects `FAL_KEY` for image/video and `ELEVENLABS_API_KEY` plus `ELEVENLABS_DEFAULT_VOICE_ID` for speech. Never put provider secrets in frontend code. Provider calls may incur charges and depend on account balance, model availability and app quota. A deployed function alone does not prove that a live provider transaction has succeeded.

## Backend

- Supabase project: `ztmjdtysyiplehjsjrev`.
- MILKY WAY tables use the `mw_` prefix.
- Private Storage bucket: `milky-way-assets`.
- Per-user RLS and asset object-path isolation.
- Edge Functions: `creative-generate`, `paddle-checkout`, `paddle-webhook`.
- The Supabase project is shared with another application; unrelated tables and functions must remain untouched.

## Deployment and validation

See [DEPLOYMENT.md](DEPLOYMENT.md). GitHub Pages must use **Source = GitHub Actions**. The deploy workflow validates inline JavaScript and runs static smoke checks before publishing.

The latest recorded workflow runs for commit `35ab2306de8171fee7d366d3ff902d0f086ffda3` completed successfully:
- GitHub Pages deployment.
- Static security analysis.
- Conservative k6 homepage smoke test (10 virtual users for 30 seconds). This is not a backend stress or capacity test.

The workflow also checks the neon emerald palette, responsive overflow protections, duplicate HTML IDs, upload signature checks, password recovery, microphone recorder hooks, audio/video studio hooks and web templates. Static checks verify source structure; they do not replace end-to-end browser testing.

## Security notes

- Browser upload signature checks are defense in depth, not a substitute for server-side MIME, signature and size validation.
- Never expose Supabase service-role keys or AI provider keys in browser code.
- Before public launch, add/verify server-side rate limits, monitoring and alerts, backups, automated browser/API tests, and staged load tests.
- Validate real authentication, provider calls and Paddle webhook signatures using test accounts and sandbox credentials. Do not share passwords or secret values in chat.

## Design and mobile

- Black, white and neon emerald visual identity.
- Responsive layout and reduced-motion support.
- Android/Chrome manual QA matrix is tracked in `QA_MATRIX.md`; physical-device checks are still required.


## Latest maintenance pass (2026-12-21)

- Fixed audio track gain so each track's selected gain is retained when playback starts and can be adjusted during playback.
- Fixed microphone recording shutdown so the microphone tracks are released after the recording is finalized, including an empty-recording message.
- Intensified neon emerald button and orbit glow while preserving reduced-motion handling.
- Updated UI copy and QA documentation to avoid claiming that the video clip queue renders transitions or composites multiple clips. It currently exports the first clip only.
- Added GitHub Actions regression checks for persistent audio gain, microphone stream cleanup and honest video feature labeling.


## Latest auth and localization maintenance (2026-12-21)

- Added confirmation-email resend with clear rate-limit and unauthorized-recipient guidance.
- Added the password-recovery completion flow using the Supabase PASSWORD_RECOVERY event and updateUser.
- Standardized the callback URL to the deployed GitHub Pages path.
- Localized core authentication controls and input placeholders across the 20 supported locale choices, including RTL direction for Arabic, Persian and Urdu.
- Added CI regression checks for signup, password login, confirmation resend, password recovery and localized auth controls.
- Bumped the PWA shell cache to v12 so installed clients fetch the updated authentication UI.
- Public signup email delivery remains dependent on verified SMTP configuration; the hosted default email service has strict sending limits and recipient restrictions.

## Security maintenance

- On 2026-12-21, legacy owner-scoped policies on `profiles`, `scans`, `findings`, `scan_category_summaries`, `subscriptions`, and `scan_usage_events` were tightened to the `authenticated` role and changed to scalar `(select auth.uid())` checks. Supabase's performance advisor no longer reports the 10 RLS initialization-plan warnings after verification.
- The existing `persist_scan_with_results` SECURITY DEFINER RPC remains callable by authenticated users because the companion SecureCheck scanner depends on it. Its body checks `auth.uid()` and writes records only for that authenticated user. Do not revoke it without migrating that companion application first.
- Leaked-password protection is still disabled at the Supabase Auth project level. Supabase documents this control as available on Pro plans and above; the current free project cannot enable it. The app enforces an eight-character minimum on new passwords, but this is not equivalent to breached-password screening.

- Added covering indexes for `mw_jobs.project_id`, `mw_usage_events.job_id`, and `scan_usage_events.scan_id` after Supabase identified these three unindexed foreign keys. The indexes were created and verified in the connected database; source SQL is in `supabase/migrations/20261221150000_index_foreign_key_columns.sql`.
- Hardened the shared SecureCheck `persist_scan_with_results` SECURITY DEFINER RPC with an empty `search_path`; the body uses schema-qualified application objects and still enforces `auth.uid()`. The authenticated EXECUTE grant is intentionally retained because the companion scanner uses this RPC.

## Authentication setup

Production authentication uses the canonical GitHub Pages callback. See [AUTH_SETUP.md](./AUTH_SETUP.md) for the exact Supabase URL allow-list and custom SMTP configuration required before public signup, confirmation and password recovery can work reliably. The frontend includes session persistence, confirmation/recovery callback handling and rate-limit feedback; SMTP credentials must remain in Supabase Dashboard and must never be committed to this repository.
