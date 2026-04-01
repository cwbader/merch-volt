-- ═══════════════════════════════════════════════════
-- VOLT MERCH-UMFRAGE: Supabase Database Setup
-- Run this in: Supabase Dashboard → SQL Editor
-- ═══════════════════════════════════════════════════

-- 1. Create the responses table
CREATE TABLE IF NOT EXISTS responses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  raw_input VARCHAR(120) NOT NULL,
  normalized VARCHAR(120) NOT NULL,
  category VARCHAR(80) NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Index for fast category aggregation
CREATE INDEX IF NOT EXISTS idx_responses_category ON responses(category);
CREATE INDEX IF NOT EXISTS idx_responses_created ON responses(created_at DESC);

-- 3. Enable Row Level Security
ALTER TABLE responses ENABLE ROW LEVEL SECURITY;

-- 4. Allow anyone to insert (anonymous survey)
CREATE POLICY "Allow anonymous inserts"
  ON responses FOR INSERT
  WITH CHECK (true);

-- 5. Allow anyone to read results
CREATE POLICY "Allow public reads"
  ON responses FOR SELECT
  USING (true);

-- 6. Optional: seed with a few test entries
-- INSERT INTO responses (raw_input, normalized, category) VALUES
--   ('T-Shirt', 't-shirt', 'T-Shirt'),
--   ('hoodie', 'hoodie', 'Hoodie'),
--   ('Sticker', 'sticker', 'Sticker'),
--   ('Trinkflasche', 'trinkflasche', 'Trinkflasche'),
--   ('tshirt', 'tshirt', 'T-Shirt'),
--   ('Jutebeutel', 'jutebeutel', 'Jutebeutel');
