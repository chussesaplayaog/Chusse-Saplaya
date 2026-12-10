-- 1. Ongeza safu ya download_count kwenye table ya tracks
ALTER TABLE tracks 
ADD COLUMN IF NOT EXISTS download_count BIGINT DEFAULT 0;

-- 2. Tengeneza function ya kuongeza +1 kila wimbo ukipakuliwa
CREATE OR REPLACE FUNCTION increment_track_download(track_id UUID)
RETURNS BIGINT
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  new_count BIGINT;
BEGIN
  UPDATE tracks
  SET download_count = COALESCE(download_count, 0) + 1
  WHERE id = track_id
  RETURNING download_count INTO new_count;
  
  RETURN new_count;
END;
$$;