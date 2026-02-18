-- Create the posts table
CREATE TABLE posts (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  slug TEXT NOT NULL UNIQUE,
  excerpt TEXT NOT NULL,
  content TEXT NOT NULL,
  category TEXT NOT NULL,
  date DATE NOT NULL,
  image_url TEXT,
  series TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Enable Row Level Security (RLS)
ALTER TABLE posts ENABLE ROW LEVEL SECURITY;

-- Allow public read access
CREATE POLICY "Allow public read access" ON posts
  FOR SELECT USING (true);

-- Allow authenticated insert/update/delete (or you can use your anon key for now if not using Auth)
-- For simplicity, if using Anon key for everything:
CREATE POLICY "Allow all access" ON posts
  FOR ALL USING (true);
