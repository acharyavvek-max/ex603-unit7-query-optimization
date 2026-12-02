-- Index 1: Supports Report B by enabling timestamp range
-- lookups across all listeners without filtering by user_id.

CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);


-- Index 2: Supports Reports A and C by filtering on user_id
-- and played_at, while covering track_id for the join.

CREATE INDEX IF NOT EXISTS idx_plays_user_played_at_cover
ON plays (user_id, played_at)
INCLUDE (track_id);