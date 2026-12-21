# Deploy MILKY WAY

## GitHub Pages
The repository contains a GitHub Actions workflow at `.github/workflows/deploy.yml`.

GitHub Pages is enabled and the deployment workflow completed successfully for the latest verified release commit `987d5ab27cca7824b36e2d5fecf27a46170956b5`.

- Published site: https://up-v-spec.github.io/milky-wayy/
- Workflow: https://github.com/up-v-spec/milky-wayy/actions
- The workflow runs JavaScript syntax validation, static security smoke checks, builds the Pages artifact, and deploys it.
- The latest observed deployment run completed with a successful build and deploy job. Re-check Actions after every later commit before assuming that commit is live.

If the site does not refresh on Android, open Chrome's menu and reload the page. The service worker shell cache was bumped to v4; if an older tab remains open, close it and reopen the site.

## Android installation
After the site is published over HTTPS:
1. Open the Pages URL in Chrome on Android.
2. Open Chrome's three-dot menu.
3. Choose **Install app** or **Add to Home screen**.

The manifest and service worker provide the installable app shell. Authentication and cloud saving require an internet connection.

## Supabase
MILKY WAY uses an additive, prefixed schema in the existing project. See `DATABASE.md`. Never commit service-role keys or AI provider secrets.
