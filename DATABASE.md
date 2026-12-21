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
- Supabase Edge Functions currently deployed: `creative-generate` (JWT required), `paddle-checkout` (JWT required), and `paddle-webhook` (JWT verification disabled as required for provider callbacks; the handler must validate the Paddle signature itself).
- `creative-generate` routes image, video and speech jobs to external providers. Live generation still depends on valid server-side provider secrets, available provider credits and a successful authenticated end-to-end test.
- `paddle-checkout` and `paddle-webhook` are deployed, but successful payment processing and subscription activation must be verified with Paddle sandbox events before production use.
- The private Storage bucket enforces a 50 MiB maximum and an allowlist of supported MIME types; browser-side file signature checks are additional defense in depth, not a substitute for server-side validation.
- The shared Supabase project has security advisor findings outside the MILKY WAY tables: leaked-password protection is disabled, a pre-existing `persist_scan_with_results` SECURITY DEFINER RPC is executable by authenticated users, and `mw_billing_webhook_events` has RLS enabled with no client policies (server-only access). The unrelated RPC and Auth setting were not modified to avoid changing another app's behavior. Review and remediate these findings before sensitive production use.
