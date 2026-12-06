-- Carry-over rows R23 (Radarr) and S21-22 (Sonarr): size ceilings only, no minimums (ruling 7).
-- Dictionarry ships every quality as min 0 / max 0 (unlimited). The max values below are our Recyclarr
-- ceilings in MB per minute; preferred is our own preferred size so it stays under the ceiling; min stays 0.
-- Radarr WEBDL-2160p max is raised 170 -> 250 as the carry-over row states (its precondition, a library p95 check,
-- was not run by this tweak; the ceiling is looser than before, never tighter).
-- Applies only if the media-management section is synced; the quality definitions are named 'Radarr' and 'Sonarr' upstream.

UPDATE radarr_quality_definitions SET min_size = 0, max_size = 90, preferred_size = 65 WHERE name = 'Radarr' AND quality_name = 'WEBDL-1080p';
UPDATE radarr_quality_definitions SET min_size = 0, max_size = 140, preferred_size = 110 WHERE name = 'Radarr' AND quality_name = 'Bluray-1080p';
UPDATE radarr_quality_definitions SET min_size = 0, max_size = 250, preferred_size = 135 WHERE name = 'Radarr' AND quality_name = 'WEBDL-2160p';
UPDATE radarr_quality_definitions SET min_size = 0, max_size = 250, preferred_size = 200 WHERE name = 'Radarr' AND quality_name = 'Bluray-2160p';

UPDATE sonarr_quality_definitions SET min_size = 0, max_size = 90, preferred_size = 65 WHERE name = 'Sonarr' AND quality_name = 'WEBDL-1080p';
UPDATE sonarr_quality_definitions SET min_size = 0, max_size = 140, preferred_size = 110 WHERE name = 'Sonarr' AND quality_name = 'Bluray-1080p';
UPDATE sonarr_quality_definitions SET min_size = 0, max_size = 170, preferred_size = 135 WHERE name = 'Sonarr' AND quality_name = 'WEBDL-2160p';
UPDATE sonarr_quality_definitions SET min_size = 0, max_size = 250, preferred_size = 200 WHERE name = 'Sonarr' AND quality_name = 'Bluray-2160p';
