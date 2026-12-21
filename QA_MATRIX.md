# MILKY WAY QA matrix

## Automated checks

- `.github/workflows/deploy.yml`: inline JavaScript syntax validation, static security checks, duplicate-ID check and feature-hook smoke checks.
- `.github/workflows/performance-smoke.yml`: k6 homepage smoke test at 10 virtual users for 30 seconds; p95 target under 2 seconds and failed-request rate under 1%. This is not a backend capacity test.
- Latest deployment build and static security smoke checks have passed on the most recent homepage change; the matching k6 performance run and CodeQL analysis are still running. Check the Actions links in the repository before treating those jobs as final.

## Manual Android Chrome matrix

| Area | Check | Expected |
|---|---|---|
| Layout | 360px and 412px viewports | No horizontal overflow; modal controls remain reachable |
| Auth | Confirmed test account | Valid credentials create a session and reveal workspace |
| Auth | Invalid credentials | Clear error without exposing sensitive details |
| Auth | New signup | Confirmation email and clear rate-limit feedback |
| Auth | Password recovery | Reset email, PASSWORD_RECOVERY callback, new password update and valid return URL |\n| Auth | Confirmation resend | Pending account can request a new confirmation email with rate-limit feedback |\n| Auth | Recovery completion | New password is saved through updateUser after a valid recovery session |\n| Localization | Language switch | Auth labels/placeholders, nav labels and RTL direction update for all 20 supported locales |
| Image | Base image and added layers | Layer selection, opacity, reorder, remove and mask brush behave correctly |
| Image | Export and save | PNG downloads; signed-in user can save to private assets |
| Audio | Two or more source files | Tracks load and play together; per-track gain values persist when playback starts, with master volume applied to the mix |
| Audio | Microphone recording | Permission prompt, capture, stop, local WebM export and microphone-track cleanup work where MediaRecorder is supported |
| Audio | Recording mix | Combined mix exports without clipping or silent tracks |
| Video | Multiple clips | Add, reorder and remove clip entries. Current export processes the first clip only; it does not composite the queue. |
| Video | Trim and effects | Preview, trim and local MP4 export work within device memory limits |
| Web | Landing page / portfolio | Templates load, blocks edit, projects save/reopen and HTML export works |
| Storage | Upload and delete | Only the signed-in owner can access their own assets |

## Not yet covered by automated tests

- Physical Android device/browser coverage and low-memory device behavior.
- Successful authentication with a real user; use a dedicated QA account and never put its password in CI. Supabase hosted default SMTP currently has restrictive recipient/hourly limits; public signup requires verified custom SMTP and the production redirect URL allow-list.
- Live AI provider transactions; require configured provider secrets, available provider accounts and budget approval.
- Paddle sandbox checkout and signed webhook round-trip; require sandbox credentials and a real test transaction.
- True multi-track video compositing, transitions, titles and audio-preserving timeline render. The current clip queue is an ordered list only; export currently processes the first clip.
- Full image transforms (move, scale, rotate), selection tools and advanced retouching.
- Custom-domain publishing, DNS and TLS verification.
- Backend stress/capacity testing and monitoring under sustained load.

## Verified backend hardening (2026-12-21)

- All public-schema tables have RLS enabled.
- The MILKY WAY asset bucket is private. Storage policies scope object paths to the authenticated user's UUID.
- Ten legacy owner-scoped policies were tightened to the authenticated role and scalar auth UID checks; the ten RLS init-plan warnings were cleared.
- Three missing foreign-key indexes were added and the performance advisor reports no remaining unindexed foreign-key findings.
- The shared SecureCheck SECURITY DEFINER RPC now uses an empty search_path. Its authenticated grant remains because the companion scanner depends on the RPC.
- Remaining security warnings: leaked-password protection is disabled in project Auth settings (Supabase documents the feature as Pro-and-above); authenticated callers can execute the shared scanner RPC by design.

## Production authentication follow-up

See [AUTH_SETUP.md](./AUTH_SETUP.md) for required Supabase Dashboard settings. Frontend callback handling and rate-limit UX are updated, but live public signup/recovery cannot be fully validated until the production redirect URL is allow-listed and custom SMTP is configured. Existing user passwords are not available to the database or repository; test with a confirmed QA account and the recovery flow.
