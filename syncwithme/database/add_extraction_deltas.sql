-- Context deltas + provenance for AI extraction
CREATE TABLE IF NOT EXISTS public.context_deltas (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  trip_id UUID REFERENCES public.trips(id) ON DELETE CASCADE,
  agent TEXT NOT NULL, -- 'preference' | 'constraint' | 'location' | 'timeline'
  confidence DECIMAL(3,2) DEFAULT 0.50,
  payload JSONB NOT NULL, -- { likesUpsert, constraintsUpsert, wishlistAdd, accommodation, locksAdd, meta }
  created_at TIMESTAMPTZ DEFAULT NOW(),
  applied BOOLEAN DEFAULT false,
  applied_at TIMESTAMPTZ
);

ALTER TABLE public.context_deltas ENABLE ROW LEVEL SECURITY;
CREATE POLICY context_deltas_rw ON public.context_deltas FOR ALL USING (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = context_deltas.trip_id AND tm.user_id = auth.uid())
) WITH CHECK (
  EXISTS (SELECT 1 FROM public.trip_members tm WHERE tm.trip_id = context_deltas.trip_id AND tm.user_id = auth.uid())
);

