-- 1. Povolenie rozšírenia pre UUID (ak nie je aktívne)
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- 2. Tabuľka: event_presets (Šablóny)
CREATE TABLE IF NOT EXISTS public.event_presets (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    title TEXT NOT NULL,
    time TEXT,
    emoji TEXT,
    color TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. Tabuľka: calendar_events (Konkrétne udalosti)
CREATE TABLE IF NOT EXISTS public.calendar_events (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    date DATE NOT NULL,
    title TEXT NOT NULL,
    time TEXT,
    color TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. Tabuľka: notes (Poznámky)
CREATE TABLE IF NOT EXISTS public.notes (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
    title TEXT,
    content JSONB,
    is_pinned BOOLEAN DEFAULT false,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. Povolenie Row Level Security (RLS)
ALTER TABLE public.event_presets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.calendar_events ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notes ENABLE ROW LEVEL SECURITY;

-- 6. Politiky: Prístup len pre prihláseného vlastníka
-- Skontrolujeme, či politiky už neexistujú, aby sme predišli chybám
DROP POLICY IF EXISTS "Owner access only" ON public.event_presets;
DROP POLICY IF EXISTS "Owner access only" ON public.calendar_events;
DROP POLICY IF EXISTS "Owner access only" ON public.notes;

CREATE POLICY "Owner access only" ON public.event_presets
    FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Owner access only" ON public.calendar_events
    FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Owner access only" ON public.notes
    FOR ALL USING (auth.uid() = user_id);
