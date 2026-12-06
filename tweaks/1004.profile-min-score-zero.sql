-- Operator decision 2026-12-06 (rulings.md, after the Task 8 wave estimate, item 2): unrated release groups are
-- allowed as a fallback. Upstream ops/82 sets the minimum custom format score to 200000 on both Efficient profiles;
-- 0 lets an unrated group's release through. Rated encodes still win by 100000+; banned groups stay at -999999.
UPDATE quality_profiles SET minimum_custom_format_score = 0 WHERE name IN ('1080p Efficient', '2160p Efficient');
