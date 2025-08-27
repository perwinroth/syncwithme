-- Add sharing and URL fields to trips table

-- Add friendly URL and trip code columns
ALTER TABLE public.trips 
ADD COLUMN friendly_url TEXT UNIQUE,
ADD COLUMN trip_code TEXT UNIQUE;

-- Create indexes for fast lookups
CREATE INDEX idx_trips_friendly_url ON public.trips(friendly_url);
CREATE INDEX idx_trips_trip_code ON public.trips(trip_code);

-- Function to generate trip codes
CREATE OR REPLACE FUNCTION generate_trip_code()
RETURNS TEXT AS $$
DECLARE
    chars TEXT := 'ABCDEFGHKLMNPQRSTUVWXYZ23456789';
    result TEXT := '';
    i INTEGER;
    code_exists BOOLEAN := TRUE;
BEGIN
    WHILE code_exists LOOP
        result := '';
        FOR i IN 1..6 LOOP
            result := result || substr(chars, floor(random() * length(chars) + 1)::INTEGER, 1);
        END LOOP;
        
        SELECT EXISTS(SELECT 1 FROM public.trips WHERE trip_code = result) INTO code_exists;
    END LOOP;
    
    RETURN result;
END;
$$ LANGUAGE plpgsql;

-- Function to generate friendly URLs
CREATE OR REPLACE FUNCTION generate_friendly_url(trip_name TEXT)
RETURNS TEXT AS $$
DECLARE
    base_slug TEXT;
    unique_id TEXT;
    final_url TEXT;
    url_exists BOOLEAN := TRUE;
    adjectives TEXT[] := ARRAY['sunny', 'cozy', 'epic', 'wild', 'calm', 'bright', 'magic', 'swift', 'golden', 'fresh', 'bold', 'zen', 'royal', 'dream', 'pure', 'wise'];
    nouns TEXT[] := ARRAY['voyage', 'quest', 'escape', 'journey', 'adventure', 'expedition', 'discovery', 'retreat', 'getaway', 'wandering', 'exploration', 'trip'];
    adjective TEXT;
    noun TEXT;
    random_num INTEGER;
BEGIN
    -- Create base slug from trip name
    base_slug := lower(regexp_replace(trip_name, '[^a-zA-Z0-9\s\-]', '', 'g'));
    base_slug := regexp_replace(base_slug, '\s+', '-', 'g');
    base_slug := regexp_replace(base_slug, '-+', '-', 'g');
    base_slug := trim(both '-' from base_slug);
    base_slug := substr(base_slug, 1, 30);
    
    WHILE url_exists LOOP
        -- Generate unique suffix
        adjective := adjectives[floor(random() * array_length(adjectives, 1) + 1)];
        noun := nouns[floor(random() * array_length(nouns, 1) + 1)];
        random_num := floor(random() * 899 + 100); -- 3-digit number
        
        unique_id := adjective || '-' || noun || '-' || random_num;
        final_url := base_slug || '-' || unique_id;
        
        SELECT EXISTS(SELECT 1 FROM public.trips WHERE friendly_url = final_url) INTO url_exists;
    END LOOP;
    
    RETURN final_url;
END;
$$ LANGUAGE plpgsql;

-- Update existing trips to have friendly URLs and trip codes
UPDATE public.trips 
SET 
    friendly_url = generate_friendly_url(name),
    trip_code = generate_trip_code()
WHERE friendly_url IS NULL OR trip_code IS NULL;