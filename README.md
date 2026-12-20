# MILKY WAY

A global creative workspace for image, video, audio, editing, landing pages and portfolios.

## Status
This repository is the foundation for the MILKY WAY web application. AI engines and account services are not considered integrated until deployed and tested.

## Architecture
- Frontend: responsive mobile-first web app.
- Backend: Supabase Auth, PostgreSQL with Row Level Security, private Storage and Edge Functions.
- AI providers: server-side adapters only; never expose provider secrets in browser code.
- Media processing: isolated workers and queued jobs.

## Security
Never commit Supabase service-role keys, provider API keys, passwords or user data. Scope all database and storage operations to the authenticated user.

## Open-source integrations
Review source-code licenses, model-weight licenses, dependencies, security and deployment cost before integration. See OPEN_SOURCE_INTEGRATION_PLAN.md.
