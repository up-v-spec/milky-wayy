# MILKY WAY

A mobile-first creative workspace for managing projects and media assets, editing images in the browser, and building landing pages.

## Implemented and connected
- Supabase email/password authentication.
- User-owned creative projects stored in PostgreSQL with Row Level Security.
- Private Supabase Storage bucket for user uploads, with asset metadata linked to the signed-in user.
- Asset library: upload, private preview/open links, and deletion.
- Browser-based image adjustments: brightness, contrast and saturation, with PNG export and save-to-library.
- GrapesJS landing-page builder with reusable blocks, project save/reopen, and standalone HTML export.
- Progressive Web App shell and responsive mobile layout.
- GitHub Actions JavaScript syntax validation before deployment.

## Not yet integrated
- AI image generation and AI image editing providers.
- Video generation, rendering and timeline editing engines.
- AI voice, speech synthesis and transcription providers.
- Payment processing, subscriptions and production usage metering.
- Portfolio publishing and custom domains.

These capabilities must not be represented as working until a real provider or processing engine is configured and tested. Provider API keys must remain server-side; never place them in browser code.

## Backend and security
- Supabase project: shared project with an existing separate application. MILKY WAY tables use the mw_ prefix and have Row Level Security enabled.
- Storage bucket: milky-way-assets (private).
- The app uses only the Supabase publishable key in the browser. Never expose service-role or secret keys.
- Existing Supabase security warnings relate to pre-existing functions and Auth configuration in the shared project. Review them before production use; do not change the other application's functions without a separate impact review.

## Deployment
See [DEPLOYMENT.md](DEPLOYMENT.md). GitHub Pages must be enabled for this repository with Source = GitHub Actions before the site can be published.

## Open-source integrations
Review source-code licenses, model-weight licenses, dependencies, security and deployment cost before integration. See [OPEN_SOURCE_INTEGRATION_PLAN.md](OPEN_SOURCE_INTEGRATION_PLAN.md).
