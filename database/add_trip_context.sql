-- TripContext storage for planner
CREATE TABLE IF NOT EXISTS public.trip_context (
  trip_id UUID PRIMARY KEY REFERENCES public.trips(id) ON DELETE CASCADE,
  accommodation JSONB DEFAULT '{}'::jsonb,
  existing_plans JSONB DEFAULT '[]'::jsonb,
  wishlist TEXT[] DEFAULT '{}',
  meta JSONB DEFAULT '{}'::jsonb,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.trip_locks (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  trip_id UUID REFERENCES public.trips(id) ON DELETE CASCADE,
  day DATE NOT NULL,
  slot TEXT NOT NULL CHECK (slot IN ('morning','afternoon','evening')),
  reason TEXT,
  start_time TIME,
  end_time TIME,
  created_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public.group_preferences (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  trip_id UUID REFERENCES public.trips(id) ON DELETE CASCADE,
  user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  likes TEXT[] DEFAULT '{}',
  dislikes TEXT[] DEFAULT '{}',
  constraints TEXT[] DEFAULT '{}',
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(trip_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.plan_snapshots (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  trip_id UUID REFERENCES public.trips(id) ON DELETE CASCADE,
  version INTEGER DEFAULT 1,
  plan JSONB NOT NULL,
  scores JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.trip_context ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.trip_locks ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.group_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.plan_snapshots ENABLE ROW LEVEL SECURITY;

-- Simple RLS: members of trip
CREATE POLICY trip_context_read ON public.trip_context FOR SELECT USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = trip_context.trip_id AND tm.user_id = auth.uid())
);
CREATE POLICY trip_context_write ON public.trip_context FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = trip_context.trip_id AND tm.user_id = auth.uid())
);
CREATE POLICY trip_context_update ON public.trip_context FOR UPDATE USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = trip_context.trip_id AND tm.user_id = auth.uid())
);

CREATE POLICY trip_locks_rw ON public.trip_locks FOR ALL USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = trip_locks.trip_id AND tm.user_id = auth.uid())
) WITH CHECK (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = trip_locks.trip_id AND tm.user_id = auth.uid())
);

CREATE POLICY group_prefs_rw ON public.group_preferences FOR ALL USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = group_preferences.trip_id AND tm.user_id = auth.uid())
) WITH CHECK (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = group_preferences.trip_id AND tm.user_id = auth.uid())
);

CREATE POLICY plan_snapshots_ro ON public.plan_snapshots FOR SELECT USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = plan_snapshots.trip_id AND tm.user_id = auth.uid())
);

CREATE POLICY plan_snapshots_insert ON public.plan_snapshots FOR INSERT WITH CHECK (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = plan_snapshots.trip_id AND tm.user_id = auth.uid())
);
