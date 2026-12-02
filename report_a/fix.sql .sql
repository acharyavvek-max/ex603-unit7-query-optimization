-- -- select count(*)
-- -- from public.plays

-- Starting point for the sprint
-- SELECT indexname 
-- FROM pg_indexes 
-- WHERE tablename = 'plays'; -- what exists now?
-- CREATE INDEX IF NOT EXISTS idx_plays_played_at ON plays (played_at);
-- ANALYZE plays;

--fix
CREATE INDEX idx_plays_user_played_at_cover
ON plays (user_id, played_at)
INCLUDE (track_id);
ANALYZE plays;

-- EXPLAIN ANALYZE
-- SELECT s.song_id, s.title, COUNT(*) AS play_count
-- FROM   plays p
-- JOIN   songs s 
-- ON s.song_id = p.track_id
-- WHERE  p.user_id = 1
--   AND  p.played_at >= '2025-01-01'
--   AND  p.played_at <  '2026-01-01'
-- GROUP  BY s.song_id, s.title
-- ORDER  BY play_count DESC, s.song_id ASC
-- LIMIT  20;