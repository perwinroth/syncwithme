import 'dotenv/config'
import { createClient } from '@supabase/supabase-js'

const supabase = createClient(process.env.NEXT_PUBLIC_SUPABASE_URL, process.env.SUPABASE_SERVICE_ROLE_KEY)

function simpleLikes(text) {
  const likes = []
  if (/art|museum/i.test(text)) likes.push('art')
  if (/beach|beaches/i.test(text)) likes.push('beaches')
  if (/cafe|coffee/i.test(text)) likes.push('cafés')
  if (/food|restaurant|dinner|lunch/i.test(text)) likes.push('restaurant')
  return Array.from(new Set(likes))
}

async function processTrip(tripId) {
  const { data: msgs } = await supabase.from('messages').select('id, user_id, content, created_at').eq('trip_id', tripId).order('created_at', { ascending: false }).limit(50)
  if (!msgs?.length) return
  const prefMap = new Map()
  for (const m of msgs) {
    const l = simpleLikes(m.content)
    if (!l.length) continue
    const existing = prefMap.get(m.user_id) || []
    prefMap.set(m.user_id, Array.from(new Set([...existing, ...l])))
  }
  for (const [userId, likes] of prefMap.entries()) {
    await supabase.from('group_preferences').upsert({ trip_id: tripId, user_id: userId, likes }, { onConflict: 'trip_id,user_id' })
  }
}

async function main() {
  const { data: trips } = await supabase.from('trips').select('id').limit(50)
  for (const t of trips || []) await processTrip(t.id)
  console.log('Extraction pass complete')
}

main().catch(err => { console.error(err); process.exit(1) })

