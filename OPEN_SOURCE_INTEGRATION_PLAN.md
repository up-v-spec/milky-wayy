# MILKY WAY — Open-source integration plan

This document is a technical roadmap, not a claim that these engines have been integrated.

## Product architecture
- **MILKY WAY application:** owns UI, user identity, projects, entitlements, usage metering and audit events.
- **Supabase (dedicated project):** Auth, Postgres, private Storage and Edge Functions. Do not reuse an unrelated project.
- **Provider adapters:** all AI-provider calls happen server-side. Keep credentials out of browser bundles.
- **Workers:** long-running image/video/audio tasks run in isolated workers with queues, timeouts, quotas and output validation.

## Suggested delivery order
1. Responsive landing page and navigation.
2. Authentication and private project workspace.
3. Landing-page builder using GrapesJS (BSD-3-Clause; re-check current license and dependencies).
4. Native portfolio module.
5. Image-generation adapter; evaluate ComfyUI (GPL-3.0; assess distribution and deployment obligations).
6. Audio generation/TTS adapter; evaluate Fish Speech and Coqui TTS only after reviewing code, model-weight, voice-data and commercial-use terms.
7. Video composition/rendering using HyperFrames and FFmpeg; review each component's license and build configuration.
8. Localization and accessibility; target the 20 most-used product languages based on user research.

## Candidate projects
- GrapesJS: https://github.com/GrapesJS/grapesjs
- ComfyUI: https://github.com/Comfy-Org/ComfyUI
- Fish Speech: https://github.com/fishaudio/fish-speech
- Coqui TTS: https://github.com/coqui-ai/TTS
- HyperFrames: https://github.com/heygen-com/hyperframes
- FFmpeg: https://ffmpeg.org/

## Non-negotiable security controls
- Enable RLS on every exposed table.
- Enforce ownership in every policy; authenticated role alone is not authorization.
- Never expose service-role or provider secrets to the browser.
- Use private buckets and policies tied to project ownership.
- Validate uploads by size, MIME type and actual file signature; scan where practical.
- Rate-limit generation endpoints and enforce per-user quotas.
- Isolate media workers; do not execute untrusted user content on the application host.
- Log job state and security-relevant events without logging secrets or sensitive payloads.

## Cost and licensing reality
A public landing page can be hosted cheaply, but production-grade image/video generation requires compute, storage and bandwidth. A free tier is suitable for a constrained prototype, not unlimited global AI generation. Review licenses for source code, dependencies, model weights, datasets and generated voice rights separately before commercial use.
