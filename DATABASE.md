# MILKY WAY database setup

## Project selection
MILKY WAY currently uses the existing Supabase project `ztmjdtysyiplehjsjrev` in `eu-west-1`. This was chosen to avoid creating a paid third project. It is shared with an earlier application, so MILKY WAY data is isolated using the `mw_` table prefix. No existing application tables were dropped or modified.

## Applied migrations
- `milky_way_core_workspace`: creates `mw_projects`, `mw_assets`, `mw_jobs`, `mw_usage_events`; enables RLS; creates a private `milky-way-assets` bucket and per-user folder policies.
- `milky_way_asset_path_isolation`: enforces that asset object paths begin with the authenticated user's UUID.

## Browser integration
The frontend uses the Supabase project URL and a publishable key. Publishable keys are designed for browser use; never add a service-role key or provider secret to frontend code.

## Current features
- Email/password sign-up and sign-in.
- Per-user project listing, creation, update and deletion.
- Save and reopen GrapesJS landing-page projects.
- Private asset bucket with user-folder isolation.
- Job and usage tables reserved for trusted backend workers.

## Important limitations
- Email confirmation may be required depending on the Supabase Auth setting.
- No image, audio or video generation provider is connected yet.
- No worker can update job status or write usage events yet; those operations are intentionally reserved for server-side credentials.
- The shared project has pre-existing security warnings on unrelated functions and Auth configuration. These were not changed because they may belong to the original app. Review them before relying on this shared project for sensitive production workloads.
