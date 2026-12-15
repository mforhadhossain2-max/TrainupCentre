-- TrainUp Centre — Supabase Cloud Database Setup (Run once in Supabase SQL Editor)
CREATE TABLE IF NOT EXISTS trainup_config (
  id TEXT PRIMARY KEY,
  data JSONB NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS trainup_payments (
  id TEXT PRIMARY KEY,
  student TEXT,
  student_id TEXT,
  course_id TEXT,
  course TEXT,
  amount INTEGER DEFAULT 0,
  method TEXT,
  sender_phone TEXT,
  trx_id TEXT,
  date TEXT,
  status TEXT DEFAULT 'Pending',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Allow direct browser access for MVP (Admin & Student apps)
ALTER TABLE trainup_config DISABLE ROW LEVEL SECURITY;
ALTER TABLE trainup_payments DISABLE ROW LEVEL SECURITY;
