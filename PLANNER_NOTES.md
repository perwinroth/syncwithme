# SyncWithMe — Real‑Only, Hotel‑Centric Planner (Working Notes)

This document captures the current architecture, what’s implemented, required keys, and how to run/push. It’s written so both of us can pick up from here in a new session without losing context.

## Core Principles

- One Google key drives everything: Places (venues/ratings/hours), Directions (routes/links), Geocoding (addresses), Time Zone (local hours checks).
- Hotel‑centric = hotel is the daily origin (and optional end). We plan from the hotel to any requested events, with realistic travel and buffers.
- Real‑only: no placeholders. If we can’t find a real concert or a viable restaurant that matches constraints, the slot remains empty and we offer only real, actionable suggestions/links.
- Humans need breaks: interstitial coffee/snack stops appear on long segments with minimal detour, plus lunch along the route, and dinner with reservation links near where you’ll be at dinnertime.

## What’s Implemented

### Multi‑Agent Extraction (Chat → TripContext)
- Route: `POST /api/trips/[id]/extract`
- Agents (confidence logged to `context_deltas`):
  - Preference: updates `group_preferences.likes`
  - Constraint: updates `group_preferences.constraints` (vegetarian/vegan/halal/kosher/gluten‑free, mobility)
  - Location: updates `trip_context.accommodation.location` (e.g., “near Gare du Nord”) and adds venue mentions to `trip_context.wishlist`
  - Timeline: detects times (“2pm”), resolves dates (“tomorrow”/weekday), inserts `trip_locks` (day, slot, time)
- TripChat calls `/extract` on new message inserts. Quick actions in chat let a user “➕ Add to wishlist” or “⏱️ Lock HH:MM”.

### TripContext + APIs
- Tables to run (Supabase SQL):
  - `database/add_trip_context.sql` → `trip_context`, `trip_locks`, `group_preferences`, `plan_snapshots`
  - `database/add_extraction_deltas.sql` → `context_deltas` (provenance)
- Planner APIs:
  - `GET /api/trips/[id]/plan` — Uses TripContext + preferences. Builds itinerary, evaluates scores, saves snapshot.
  - `GET /api/itinerary` — Ad‑hoc demo (no DB).
  - `POST /api/trips/[id]/context/wishlist`, `POST /api/trips/[id]/locks` — Update TripContext.
  - `GET /api/trips/[id]/deltas` — View extraction deltas; `POST /api/trips/[id]/deltas/[deltaId]/apply|discard` — Apply/ignore.

### Planner (Global, City‑Agnostic)
- Starts at hotel (origin) every day; routes via Google Directions with buffers.
- RequiredEvents supported (generic) — can be slotted by start time.
- Wishlist rotation + de‑duplication — avoid using same anchor on multiple days unless requested.
- Interstitial stops: coffee/snack along the route with minimal detour and diet filters.
- Lunch along route: matched to cuisines/diet.
- Dinner suggestions near last location (or near hotel when returning): real, reservation‑ready links when available.
- Local date math (`addDaysLocal`) avoids duplicate day labels.

### Evaluator + Snapshots
- Heuristic scores: logistics/variety/hotelOptimized/practicality.
- Suggestions when under thresholds (e.g., “End nearer to hotel”, “Reduce walking”).
- `plan_snapshots` saves plan + scores per request.

### Concerts Adapter (global) — Ticketmaster stub
- `lib/planner/adapters/concerts.ts` — Ticketmaster Discovery API support.
- Evening slot can be filled with real shows (artist, venue, time, URL) once `TICKETMASTER_API_KEY` is set.
- If no show found: we leave the slot empty and present a real “Browse Shows” link (no placeholders).

## Required Accounts & Keys (Real‑Only)

### Core
- Google Maps Platform (required): https://console.cloud.google.com/
  - Enable: Places, Directions, Geocoding, Time Zone
  - Env: `GOOGLE_MAPS_API_KEY`

### Events (Concerts)
- Ticketmaster Developer: https://developer.ticketmaster.com/
  - Env: `TICKETMASTER_API_KEY`
- Optional backups: Eventbrite API (https://www.eventbrite.com/platform/api), Songkick (https://www.songkick.com/developer)

### Reservations (optional for live times)
- OpenTable / Partner (affiliation, reservation links): https://www.opentable.com/affiliate-program
  - We can deep‑link to reservation pages immediately; partner tokens add tracking/slots if approved.
- TheFork (Tripadvisor), Quandoo (EU), Yelp Fusion (backup discovery).

### Flights/Hotels (future)
- Amadeus (https://developers.amadeus.com/), Skyscanner (https://partners.skyscanner.net/), Kiwi Tequila (https://tequila.kiwi.com/), Booking.com affiliate, Expedia EPS.

## Environment Variables (recommended)

```
GOOGLE_MAPS_API_KEY=...
TICKETMASTER_API_KEY=...            # optional, enables real concerts
EVENTBRITE_OAUTH_TOKEN=...          # optional
YELP_API_KEY=...                    # optional (backup discovery)
OPENTABLE_AFFILIATE=...             # optional (tracking params)
```

## UI Endpoints (Next.js)

- `/itinerary` — Ad‑hoc tester (city/start/days), shows plan + scores/suggestions.
- `/plan/[id]/itinerary` — Per‑trip itinerary page with Suggestions panel (Apply/Discard), wishlist/lock actions.
- Chat quick actions appear under messages when applicable.

## How to Run Locally

1) In Supabase, run:
   - `database/add_trip_context.sql`
   - `database/add_extraction_deltas.sql`
2) Frontend dev:
   - `cd ~/Desktop/syncwithme/frontend`
   - `npm run dev` (port can be set with `-p` e.g., 3007)
3) Open:
   - `/plan/{tripId}/itinerary` — per-trip
   - `/itinerary` — ad‑hoc tester
4) Ensure `GOOGLE_MAPS_API_KEY` is in `frontend/.env.local` (already present).

## Real‑Only Behavior

- Concerts: Only real shows (Ticketmaster) in evening slot. If none: leave empty + real “Browse Shows” link — never a generic “go to arena”.
- Restaurants: Only real options with validated links. If no viable matches: show only real alternates with links.
- Venues: All choices come from Google Places; opening hours validated in local time; websites validated.

## GitHub Push (perwinroth/syncwithme)

If you haven’t created the repo yet:
1) Create: https://github.com/new (owner: `perwinroth`, name: `syncwithme`, no README)
2) From project root:
```
cd ~/Desktop/syncwithme
git init
git add .
git commit -m "Initialize monorepo: planner + APIs + UI + extraction"
git branch -M main
git remote add origin https://github.com/perwinroth/syncwithme.git
git push -u origin main
```
If you have 2FA, use a GitHub Personal Access Token (classic, repo scope) as the password when prompted.

Note: If you ever see the “embedded git repository” warning, remove nested `.git` folders (e.g., `rm -rf frontend/.git`), then:
```
git rm --cached -r frontend
git add frontend
git commit -m "De-nest frontend repo into monorepo"
git push
```

## Next Planned Upgrades

- Wire up Ticketmaster (real concerts worldwide) and enforce strict real-only for evening slots.
- Surface interstitial stops and dinner reservation suggestions directly in the itinerary UI with “Add” buttons.
- Add RequiredEvents + MealPreferences to TripContext and a UI to manage them.
- Evaluator hardening: meal coverage, refreshment cadence, whole-day event sanity, real-only enforcement check.
- Optional: OpenTable/TheFork integration for reservation times; setup screen showing integration status and key presence.

---

This doc is the handoff anchor. In a new chat, just mention **PLANNER_NOTES.md** to resume with this exact scope and constraints.

