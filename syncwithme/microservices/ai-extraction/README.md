AI Extraction Worker (prototype)

Purpose: read recent chat messages per trip from Supabase, extract locations/preferences/constraints/timeline, and upsert TripContext + Group Preferences + Locks.

Run locally:
- Requires env: NEXT_PUBLIC_SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY
- node worker.mjs

