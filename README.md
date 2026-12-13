# ARC V7 — LIQUID INFINITY

A complete, mobile-first ARC web/PWA project. This release preserves the V3–V6 product modules and upgrades the interface to a fluid Liquid Glass system.

## Project structure
- `index.html` — app shell and module mount points
- `styles.css` — Liquid Glass design system, responsive layouts and motion
- `app.js` — app state, modules, interactions and local persistence
- `icon.svg`, `icon-192.png`, `icon-512.png` — ARC app icons
- `manifest.webmanifest` — PWA install metadata
- `sw.js` — offline app-shell caching
- `supabase/schema.sql` — optional backend schema starter
- `supabase/functions/arc-coach/index.ts` — secure AI endpoint starter
- `IMPLEMENTATION-PLAN.md` — feature inventory, migration and QA notes

## Included modules
Overview/dashboard and quote; Pomodoro focus timer and history; habits and weekly activity; goals and milestones; workout logger and exercise routines; recovery/sleep; journal; XP, levels and achievements; study tracker; nutrition and water; breathing; Coach interface; private progress/skill scan; leaderboard preview; digital discipline and manual screen-time; calendar; finance; analytics.

## Deploy to the new `arc-v7` GitHub repository
1. Download and extract this ZIP.
2. Open the **new** `arc-v7` repository. Do not change your older ARC repositories.
3. Upload the **contents** of the `ARC-V7-LIQUID-INFINITY` folder to the repository root. `index.html` must be at the root, beside `styles.css` and `app.js`.
4. Commit to `main`.
5. In Settings → Pages, select Deploy from a branch → `main` → `/ (root)`.
6. Open the HTTPS Pages URL in Chrome on Android. Use the browser menu → Install app / Add to Home screen.

## Data migration
The app reads the existing ARC V7 key first, then older V6/V5/V4/V3 storage keys as implemented in `app.js`, and writes to `arc-v7-data`. Older keys are not deliberately deleted. Keep the same website origin to retain browser localStorage. Export/backup is recommended before changing deployments.

## Capability boundaries
- Coach currently uses a local/offline response engine. The included Supabase function is a starter; live generative AI requires a configured provider and server-side secret. Never put provider API keys in browser JavaScript.
- Progress Scan tracks personal skill/training milestones and notes. It does not rate appearance, estimate body fat or diagnose health.
- Leaderboard is a local preview until authentication, database policies and moderation are configured.
- Screen-time is manually entered. A browser PWA cannot block other Android apps or read Android system usage data.
- This is an installable web/PWA, not a native APK.
- Data is stored in this browser on this device unless a backend sync is configured.

## Local development
Serve this folder over HTTP/HTTPS (for example with VS Code Live Server). Service workers and PWA installation require a secure context; opening the HTML as a local file will not enable those features.
