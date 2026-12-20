# Deploy MILKY WAY

## GitHub Pages
The repository contains a GitHub Actions workflow at `.github/workflows/deploy.yml`.

The first deployment currently stops at `actions/configure-pages` because the connected GitHub App cannot enable Pages for the repository (GitHub returns `Resource not accessible by integration`). This is a repository-level setting, not a build-code failure.

One owner action is required:
1. Open https://github.com/up-v-spec/milky-wayy/settings/pages
2. Under **Build and deployment**, choose **GitHub Actions** as the source.
3. Save if GitHub presents a Save button.
4. Open https://github.com/up-v-spec/milky-wayy/actions and re-run the failed deployment, or push a new commit.

Once Pages is enabled, the workflow builds the static site artifact and deploys it. The Pages URL will appear in Settings → Pages and in the workflow deployment environment.

## Android installation
After the site is published over HTTPS:
1. Open the Pages URL in Chrome on Android.
2. Open Chrome's three-dot menu.
3. Choose **Install app** or **Add to Home screen**.

The manifest and service worker provide the installable app shell. Authentication and cloud saving require an internet connection.

## Supabase
MILKY WAY uses an additive, prefixed schema in the existing project. See `DATABASE.md`. Never commit service-role keys or AI provider secrets.
