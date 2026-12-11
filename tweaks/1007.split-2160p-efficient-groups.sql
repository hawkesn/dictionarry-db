-- Rank 2160p above 1080p and below in "2160p Efficient" (operator decision 2026-12-10, John Wick RSS near-miss).
-- Upstream ops/42 op 1754 deleted the separate "1080p Efficient" group and ops/94 op 2998 left all 15 allowed qualities
-- in ONE group, so Radarr treats them as the same quality and ranks releases on custom-format score alone. A 1080p DUAL
-- release outscored a 2160p file and RSS offered it as an upgrade; 41 of 104 4K files score below a plain 1080p WEB-DL.
-- Fix: "2160p Efficient" keeps only the 2160p qualities (still the cutoff, position 0, upgrade_until = 1) and a new
-- group "1080p and below" holds the other 13, ranked directly below it. Quality rank now beats score: a 4K file never
-- "upgrades" to 1080p, a 1080p-only movie still upgrades to 4K, and lower qualities stay allowed so new movies can
-- start at 1080p. Idempotent: every step is guarded on the new group not existing yet (or on rows still in the old group).

INSERT INTO quality_groups (quality_profile_name, name)
SELECT '2160p Efficient', '1080p and below'
WHERE NOT EXISTS (SELECT 1 FROM quality_groups WHERE quality_profile_name = '2160p Efficient' AND name = '1080p and below');

-- Move the non-2160p members; the 2160p members hold positions 0-1, so the rest renumber from 0.
UPDATE quality_group_members SET quality_group_name = '1080p and below', position = position - 2
WHERE quality_profile_name = '2160p Efficient' AND quality_group_name = '2160p Efficient'
  AND quality_name NOT IN ('Bluray-2160p', 'WEBDL-2160p', 'WEBRip-2160p');

-- Make room at position 1 (directly under the 2160p group at 0) for the new group, then add it enabled, not the cutoff.
UPDATE quality_profile_qualities SET position = position + 1
WHERE quality_profile_name = '2160p Efficient' AND position >= 1
  AND NOT EXISTS (SELECT 1 FROM quality_profile_qualities WHERE quality_profile_name = '2160p Efficient' AND quality_group_name = '1080p and below');

INSERT INTO quality_profile_qualities (quality_profile_name, quality_name, quality_group_name, position, enabled, upgrade_until)
SELECT '2160p Efficient', NULL, '1080p and below', 1, 1, 0
WHERE NOT EXISTS (SELECT 1 FROM quality_profile_qualities WHERE quality_profile_name = '2160p Efficient' AND quality_group_name = '1080p and below');
