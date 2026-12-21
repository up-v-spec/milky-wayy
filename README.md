# MILKY WAY

Mobile-first creative workspace with private project storage, media generation, image editing and visual website creation.

## Connected capabilities
- Supabase email/password authentication and user-owned projects protected by RLS.
- Private media library: upload, preview, open and delete user-owned assets.
- Browser image editor: brightness, contrast and saturation; PNG export and save to private storage.
- GrapesJS landing-page and portfolio builder, reusable blocks, save/reopen and standalone HTML export.
- Media previews for generated or uploaded images, audio and video.
- AI generation is routed through the authenticated Supabase Edge Function `creative-generate`: FLUX Pro image, Kling video and ElevenLabs multilingual speech. Jobs and outputs are stored in the user's private library.
- Paddle checkout functions are deployed; plan activation depends on verified webhook processing.
- PWA manifest and service worker for Android installation.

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
