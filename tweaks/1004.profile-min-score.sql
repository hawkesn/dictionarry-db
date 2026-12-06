-- Operator decisions 2026-12-06 (rulings.md): unrated release groups are allowed as a fallback (item 2), and stereo-only
-- titles must still be grabbable under the surround guard v3. Upstream ops/82 sets 200000 on both Efficient profiles.
-- -3110000 sits just below the stereo penalty (-3100000, tweak 1006): a stereo-only release with a stack of 0 passes,
-- a surround release is always well above it, and every hard block (-10000000, tweak 1005, plus the largest positive
-- stack of about 2.98M) stays below it. Banned groups and other blocks still fail.
UPDATE quality_profiles SET minimum_custom_format_score = -3110000 WHERE name IN ('1080p Efficient', '2160p Efficient');
