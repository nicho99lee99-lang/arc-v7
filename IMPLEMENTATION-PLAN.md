# ARC V7 — LIQUID INFINITY | Implementation Plan

## Release objective
Preserve the V3–V6 feature set and deliver a complete, independently deployable project in the new `arc-v7` repository. V7 adds a Liquid Glass visual system and targeted improvements to workout, focus timer, habits, breathing, progress scan and leaderboard preview.

## Preserved feature inventory
### V3 foundation
- Overview/dashboard and quote of the day
- Pomodoro focus timer and focus history
- Habit tracking and weekly activity
- Goals and milestones
- Workout logging and workout history
- Sleep logging and recovery history
- Journal and journal history
- XP, levels, streaks and achievements
- Study session tracking
- Calendar events
- Finance tracking
- Analytics

### V4 additions
- Nutrition/meal logging and water counter
- Calisthenics/strength milestones
- Manual screen-time logging and focus commitment UI
- Breathing and mindful-break logging
- Private progress journal/scan
- Leaderboard preview and community/privacy information
- ARC Coach interface and local coaching fallback
- Supabase schema and Edge Function starter

### V5/V6 refinements
- Responsive monochrome-to-liquid-glass visual evolution
- Searchable exercise library and workout logging
- Mobile navigation, light/dark support where implemented, reduced-motion support
- Improved offline Coach critique, PWA metadata and offline shell
- Local storage migration and backward compatibility

## V7 enhancements
- Layered translucent Liquid Glass surfaces, blur, lighting and fluid transitions
- Refreshed navigation iconography
- Improved workout logger and exercise selection
- Animated focus timer and session controls
- Habit completion feedback and reversible XP
- Guided breathing timer with animated visual pacing
- Private Progress Scan for skills and training milestones
- Leaderboard preview with privacy-conscious local data

## Data compatibility
- Preserve V3–V6 records by reading legacy storage keys before initializing defaults.
- Write new records under `arc-v7-data`.
- Never intentionally delete prior version keys.
- Keep the deployed site origin unchanged when carrying forward browser localStorage.

## Capability boundaries
- Coach is offline/local until a server-side AI provider is configured.
- Leaderboard is a local preview until authentication and backend services exist.
- Screen-time is manual and the PWA does not provide OS-level app blocking.
- Progress Scan is not a body-composition or appearance scoring tool.

## QA checklist
- [ ] `node --check app.js`
- [ ] Validate `manifest.webmanifest` as JSON
- [ ] Confirm all 17 modules render and navigation works
- [ ] Test focus start/pause/resume/reset and session history
- [ ] Test habit completion/undo and XP reversal
- [ ] Test workout entry and history
- [ ] Test breathing start/stop
- [ ] Test goals, sleep, journal, study, nutrition, water, discipline, calendar, finance and analytics
- [ ] Test Coach send/Enter and chat persistence
- [ ] Test progress milestones and leaderboard preview
- [ ] Check 360px, 390px, tablet and desktop layouts
- [ ] Check PWA install and offline shell over HTTPS
