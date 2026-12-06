-- Carry-over rows R5 (Radarr profile language Any). Upstream already sets Any on both Efficient profiles;
-- this pins it so an upstream change to the profile language cannot slip through. Sonarr profiles carry
-- no language field; the language filtering is the upstream CF "Not Original or English" (-999999, rows R4/S1).

DELETE FROM quality_profile_languages WHERE quality_profile_name IN ('1080p Efficient', '2160p Efficient');
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) VALUES ('1080p Efficient', 'Any', 'simple');
INSERT INTO quality_profile_languages (quality_profile_name, language_name, type) VALUES ('2160p Efficient', 'Any', 'simple');
