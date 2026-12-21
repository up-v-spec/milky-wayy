# MILKY WAY QA matrix

## Automated
- `deploy.yml`: inline JavaScript syntax and static safety checks.
- `performance-smoke.yml`: 10 VUs / 30 seconds against the public GitHub Pages homepage; thresholds p95 under 2 seconds and failed requests below 1%.

## Manual Android Chrome matrix
| Area | Check | Expected |
|---|---|---|
| Layout | 360px / 412px viewport | No horizontal page overflow or overlapping modal controls |
| Auth | Existing confirmed user | Valid credentials create a session and reveal workspace |
| Auth | Invalid password | Clear invalid-credentials message |
| Auth | New signup | Confirmation message; do not repeatedly request emails |
| Auth | Password reset | Email sent and redirect returns to app |
| Image | Base image + added layer | Layer list, opacity, reorder, mask painting and PNG export |
| Audio | Two or more audio files | Tracks load, play together, individual gain controls work |
| Audio | Record mix | WebM download is produced on browsers supporting MediaRecorder |
| Video | Single MP4/WebM | Preview, trim and MP4 export work within device memory limits |
| Web | Landing page / portfolio | Blocks can be edited, saved and exported |
| Storage | Upload and delete | Only signed-in owner can access own assets |

## Not yet covered by automated tests
- Real device/browser farm coverage; GitHub Actions does not emulate all Android hardware.
- Auth success with a real user password; use a dedicated QA account and never put its password in CI.
- Live AI provider transactions; require provider secrets and budget approval.
- Paddle sandbox checkout and signed webhook round-trip; require sandbox credentials and a test transaction.
- Multi-track video timeline, transitions, effects and audio-preserving render.
- Full layered-image transform tools (move/scale/rotate) and advanced brush controls.
- Full custom-domain publishing and DNS/TLS verification.
