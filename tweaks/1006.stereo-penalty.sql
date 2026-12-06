-- Surround guard v3 (rulings.md): stereo or mono audio must never outrank any surround release, in any tier. The penalty
-- is larger than the whole positive spread of the Efficient profiles (conservative bound: the three largest positive
-- CFs plus every small positive, about 2.98M), and the minimum score (1004) sits just below the penalty so a stereo-only
-- title with no other CF still passes. Runs after 1005 so the block rescore does not touch it. Replaces the -900 set in 1001.
UPDATE quality_profile_custom_formats SET score = -3100000
WHERE quality_profile_name IN ('1080p Efficient', '2160p Efficient') AND custom_format_name = 'Stereo or Mono Audio (local)';
