# MILKY WAY

Mobile-first creative workspace with private project storage, media generation, image editing and visual website creation.

## Connected capabilities
- Supabase email/password authentication and user-owned projects protected by RLS.
- Private media library: upload, preview, open and delete user-owned assets.
- Browser image editor: brightness, contrast and saturation; PNG export and save to private storage.
- Multi-track audio mixing with per-track gain and WebM mix recording (browser Web Audio / MediaRecorder support required).
- Image layer stack with opacity, reorder controls and a destructive mask-paint brush.
- Creator, product and agency starter templates in the web builder.
- Account recovery through Supabase email password-reset flow.
- Local video utility: browser-side FFmpeg trim and MP4 export (device memory and codec support dependent).
- Audio waveform utility: local file preview, waveform navigation and playback using WaveSurfer.js.
- Open-source notices and license inventory: `OPEN_SOURCE_NOTICES.md`.
- GrapesJS landing-page and portfolio builder, reusable blocks, save/reopen and standalone HTML export.
- Media previews for generated or uploaded images, audio and video.
- AI generation is routed through the authenticated Supabase Edge Function `creative-generate`: FLUX Pro image, Kling video and ElevenLabs multilingual speech. Jobs and outputs are stored in the user's private library.
- Paddle checkout functions are deployed; plan activation depends on verified webhook processing.
- PWA manifest and service worker for Android installation.

## Current limitations
- The video tool is a trim/export utility, not yet a full multi-track nonlinear editor with transitions, titles, effects or timeline mixing.
- The audio tool currently visualizes and plays a single audio file; multitrack mixing, recording and mastering are not yet implemented.
- The image tool is a basic adjustment editor; layers, masks and advanced retouching remain future work.
- Browser-based FFmpeg may be memory-intensive on mobile devices. Use short clips on phones until device testing is completed.
- The integrated UI uses MILKY WAY branding while third-party copyright and license notices remain in `OPEN_SOURCE_NOTICES.md`.

## Provider prerequisites
AI generation requires server-side Supabase secrets: `FAL_KEY` for image/video and `ELEVENLABS_API_KEY` plus `ELEVENLABS_DEFAULT_VOICE_ID` for speech. Never put provider secrets in frontend code. The UI reports missing configuration when a provider is unavailable. Provider calls incur provider charges and are subject to account balance, model availability and app quota.

## Backend
- Supabase project `ztmjdtysyiplehjsjrev`; MILKY WAY tables use the `mw_` prefix.
- Private Storage bucket: `milky-way-assets`.
- Per-user RLS and asset object path isolation.
- Existing Supabase Edge Functions: `creative-generate`, `paddle-checkout`, `paddle-webhook`.
- The Supabase project is shared with another application; unrelated tables/functions were not modified.

## Deployment
See [DEPLOYMENT.md](DEPLOYMENT.md). GitHub Pages must be enabled with **Source = GitHub Actions**. The repository's deploy workflow validates inline JavaScript using `node --check` before uploading the static site. A completed deployment must be confirmed in GitHub Actions before relying on a live URL.

## Security and validation updates
- The visual theme is black and orange (`#ff6a00`) across the primary and secondary theme rules.
- Browser uploads now validate file signatures for supported image, video, audio and PDF types before sending data to private storage; this is a client-side defense in depth, not a replacement for server-side validation.
- GitHub Actions checks inline JavaScript syntax and runs static smoke checks for the 20 language dictionaries, exposed server secrets/provider keys, palette consistency, and upload signature validation.
- Supabase review confirmed Row Level Security is enabled on all nine `mw_` tables and private Storage object policies scope operations to the authenticated user's folder. No critical security findings were returned by the latest Supabase check.

## Production readiness limits
- No load test or capacity benchmark has been run. Do not treat the current free hosting configuration as proven for high traffic.
- Before a public launch, add automated browser/API tests, server-side upload MIME/signature and size enforcement, rate limits at the edge, monitoring/alerts, backups, and a staged load test. Increase Supabase and provider capacity based on measured usage.
- A GitHub Actions run for the latest commits was not returned by the connected repository status lookup, so deployment success is not yet confirmed.


## Quality and performance checks
- GitHub Actions validates inline JavaScript syntax, duplicate HTML IDs, auth recovery hooks, media editor hooks and the emerald brand palette.
- A conservative k6 smoke test runs 10 virtual users for 30 seconds against the public homepage. This is a basic static-site latency/availability check, not a full backend stress test.
- Android/Chrome manual test matrix: 360px and 412px viewport widths; account sign-in, email confirmation, password recovery, modal scrolling, image upload/edit/export, audio multi-track playback/recording, video trim, and page-builder save/export.


## Latest studio updates
- Neon emerald theme with subtle animated ambient lighting and reduced-motion support.
- Video Studio supports multiple imported clip entries, clip reordering/removal, local trim/export and selectable color effects (grayscale, vintage, bright).
- Audio Studio supports microphone recording to a local WebM download, multi-track playback, per-track gain and master volume.
- The current multi-clip list is an organizer; export currently processes the first selected clip only. Crossfade/wipe transitions and a true multi-track rendered timeline are not implemented yet.
- Background motion is currently generated by lightweight CSS effects. The supplied MP4 must be uploaded to a public asset host before it can become the shared site-wide video background.
