-- Operator decision 2026-12-06 (surround guard v3, rulings.md): make every hard block on the two Efficient profiles much
-- harder than any stereo penalty, so the stereo penalty (1006) and the minimum (1004) can sit between them.
-- Generic on purpose: a WHERE on score and profile, not a CF list, so blocks upstream adds later are caught on every
-- compile. Runs after every tweak that sets a -999999 score (1000 DV Disc P7). Anything at -999999 or lower becomes
-- -10000000 (Radarr stores scores as 32-bit integers; -10000000 fits).
UPDATE quality_profile_custom_formats SET score = -10000000
WHERE quality_profile_name IN ('1080p Efficient', '2160p Efficient') AND score <= -999999;
