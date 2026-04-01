-- ============================================================
-- KOLABORA — Supabase Schema
-- Jalankan script ini di Supabase Dashboard > SQL Editor
-- ============================================================

-- ============================================================
-- TABLES
-- ============================================================

-- Profiles (extends auth.users 1:1)
CREATE TABLE profiles (
  id              UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  role            TEXT NOT NULL CHECK (role IN ('umkm', 'kreator')),
  full_name       TEXT NOT NULL DEFAULT '',
  avatar_url      TEXT,
  bio             TEXT,
  phone_number    TEXT,
  business_name   TEXT,
  city            TEXT NOT NULL DEFAULT 'Medan',
  portfolio_links JSONB NOT NULL DEFAULT '[]',
  categories      TEXT[] NOT NULL DEFAULT '{}',
  avg_rating      NUMERIC(3,2) NOT NULL DEFAULT 0,
  rating_count    INT NOT NULL DEFAULT 0,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at      TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Projects (posted by UMKM)
CREATE TABLE projects (
  id                UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  owner_id          UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  title             TEXT NOT NULL,
  description       TEXT NOT NULL,
  category          TEXT NOT NULL CHECK (category IN ('fotografi','desain','video','sosmed','copywriting','musik')),
  budget_min        INT,
  budget_max        INT,
  deadline          DATE,
  status            TEXT NOT NULL DEFAULT 'open' CHECK (status IN ('open','in_progress','completed','cancelled')),
  accepted_offer_id UUID,
  offer_count       INT NOT NULL DEFAULT 0,
  created_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at        TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Offers (submitted by Kreator)
CREATE TABLE offers (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id    UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  kreator_id    UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  price         INT NOT NULL,
  timeline_days INT NOT NULL,
  message       TEXT NOT NULL,
  status        TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','accepted','rejected','withdrawn')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (project_id, kreator_id)
);

-- Reviews (UMKM rates Kreator after completion)
CREATE TABLE reviews (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  project_id   UUID NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  reviewer_id  UUID NOT NULL REFERENCES profiles(id),
  kreator_id   UUID NOT NULL REFERENCES profiles(id),
  rating       INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  comment      TEXT,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (project_id, reviewer_id)
);


-- ============================================================
-- TRIGGERS
-- ============================================================

-- 1. Auto-create profile row when user signs up
CREATE OR REPLACE FUNCTION handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
  INSERT INTO profiles (id, full_name, role)
  VALUES (
    NEW.id,
    COALESCE(NEW.raw_user_meta_data->>'full_name', ''),
    COALESCE(NEW.raw_user_meta_data->>'role', 'kreator')
  );
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION handle_new_user();


-- 2. Recalculate kreator avg_rating after review inserted
CREATE OR REPLACE FUNCTION update_kreator_rating()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE profiles
  SET
    avg_rating   = (SELECT ROUND(AVG(rating)::NUMERIC, 2) FROM reviews WHERE kreator_id = NEW.kreator_id),
    rating_count = (SELECT COUNT(*) FROM reviews WHERE kreator_id = NEW.kreator_id),
    updated_at   = NOW()
  WHERE id = NEW.kreator_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_review_inserted
  AFTER INSERT ON reviews
  FOR EACH ROW EXECUTE FUNCTION update_kreator_rating();


-- 3. Increment offer_count on project when offer inserted
CREATE OR REPLACE FUNCTION increment_offer_count()
RETURNS TRIGGER AS $$
BEGIN
  UPDATE projects
  SET offer_count = offer_count + 1, updated_at = NOW()
  WHERE id = NEW.project_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_offer_inserted
  AFTER INSERT ON offers
  FOR EACH ROW EXECUTE FUNCTION increment_offer_count();


-- 4. Update updated_at timestamps automatically
CREATE OR REPLACE FUNCTION touch_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER profiles_updated_at BEFORE UPDATE ON profiles FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER projects_updated_at BEFORE UPDATE ON projects FOR EACH ROW EXECUTE FUNCTION touch_updated_at();
CREATE TRIGGER offers_updated_at   BEFORE UPDATE ON offers   FOR EACH ROW EXECUTE FUNCTION touch_updated_at();


-- ============================================================
-- ROW LEVEL SECURITY (RLS)
-- ============================================================

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE offers   ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews  ENABLE ROW LEVEL SECURITY;

-- PROFILES
CREATE POLICY "profiles: public read" ON profiles FOR SELECT USING (true);
CREATE POLICY "profiles: own update"  ON profiles FOR UPDATE USING (auth.uid() = id);
CREATE POLICY "profiles: own delete"  ON profiles FOR DELETE USING (auth.uid() = id);

-- PROJECTS
CREATE POLICY "projects: public read open"   ON projects FOR SELECT USING (true);
CREATE POLICY "projects: umkm insert"        ON projects FOR INSERT WITH CHECK (
  auth.uid() = owner_id
  AND (SELECT role FROM profiles WHERE id = auth.uid()) = 'umkm'
);
CREATE POLICY "projects: own update"         ON projects FOR UPDATE USING (auth.uid() = owner_id);
CREATE POLICY "projects: own delete"         ON projects FOR DELETE USING (auth.uid() = owner_id AND status = 'open');

-- OFFERS
CREATE POLICY "offers: kreator or owner read" ON offers FOR SELECT USING (
  auth.uid() = kreator_id
  OR auth.uid() IN (SELECT owner_id FROM projects WHERE id = project_id)
);
CREATE POLICY "offers: kreator insert" ON offers FOR INSERT WITH CHECK (
  auth.uid() = kreator_id
  AND (SELECT role FROM profiles WHERE id = auth.uid()) = 'kreator'
  AND (SELECT status FROM projects WHERE id = project_id) = 'open'
);
CREATE POLICY "offers: own update"     ON offers FOR UPDATE USING (
  auth.uid() = kreator_id
  OR auth.uid() IN (SELECT owner_id FROM projects WHERE id = project_id)
);
CREATE POLICY "offers: own delete"     ON offers FOR DELETE USING (auth.uid() = kreator_id AND status = 'pending');

-- REVIEWS
CREATE POLICY "reviews: public read"   ON reviews FOR SELECT USING (true);
CREATE POLICY "reviews: umkm insert"   ON reviews FOR INSERT WITH CHECK (
  auth.uid() = reviewer_id
  AND (SELECT role FROM profiles WHERE id = auth.uid()) = 'umkm'
  AND EXISTS (
    SELECT 1 FROM projects
    WHERE id = project_id
      AND owner_id = auth.uid()
      AND status = 'completed'
  )
);


-- ============================================================
-- STORAGE BUCKETS
-- (Buat manual di Supabase Dashboard > Storage)
-- ============================================================
-- Bucket: avatars   — Public: true
-- Bucket: portfolios — Public: true
--
-- Policy untuk avatars:
--   SELECT: public (semua bisa baca)
--   INSERT: auth.uid() IS NOT NULL (user yang login)
--   UPDATE: (storage.foldername(name))[1] = auth.uid()::text
--   DELETE: (storage.foldername(name))[1] = auth.uid()::text


-- ============================================================
-- INDEXES (untuk performa query)
-- ============================================================
CREATE INDEX idx_projects_owner     ON projects(owner_id);
CREATE INDEX idx_projects_category  ON projects(category);
CREATE INDEX idx_projects_status    ON projects(status);
CREATE INDEX idx_projects_created   ON projects(created_at DESC);
CREATE INDEX idx_offers_project     ON offers(project_id);
CREATE INDEX idx_offers_kreator     ON offers(kreator_id);
CREATE INDEX idx_reviews_kreator    ON reviews(kreator_id);
