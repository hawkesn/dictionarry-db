-- Surround guard (rulings.md ruling 1; no carry-over row). Neither the old rules nor Dictionarry stop a
-- stereo or mono release replacing a surround release of the same tier. Dictionarry has no stereo/mono CF.
-- This local CF matches releases that carry stereo or mono audio and no surround/Atmos marker, and scores
-- them -900: more than the widest audio-CF spread in the Efficient profiles (FLAC 800 over none), less than
-- the 1000 gap between tiers, so a stereo release only loses to a surround release of the same tier and is
-- still accepted when nothing else exists (the profile minimum is -1000, tweak 1004, and no other negative CF applies).
-- v3: the score below is replaced by tweak 1006 (-3100000) and the profile minimum by 1004; the arithmetic is in 1006.
-- Idempotent: removes the CF and its own regexes first, then recreates them.

DELETE FROM quality_profile_custom_formats WHERE custom_format_name = 'Stereo or Mono Audio (local)';
DELETE FROM condition_patterns WHERE custom_format_name = 'Stereo or Mono Audio (local)';
DELETE FROM custom_format_conditions WHERE custom_format_name = 'Stereo or Mono Audio (local)';
DELETE FROM custom_formats WHERE name = 'Stereo or Mono Audio (local)';
DELETE FROM regular_expressions WHERE name IN ('Local - Stereo or Mono', 'Local - Surround or Atmos');

INSERT INTO regular_expressions (name, pattern, description) VALUES ('Local - Stereo or Mono', '(?<!\d)[12][ .]0(?!\d)|\b(stereo|mono)\b', 'Local tweak: 1.0 / 2.0 channel layout or the words stereo / mono.');
INSERT INTO regular_expressions (name, pattern, description) VALUES ('Local - Surround or Atmos', '(?<!\d)[3-9][ .][01](?!\d)|\b(atmos|ddpa)(\b|\d)', 'Local tweak: 3.x-9.x channel layout or Atmos.');

INSERT INTO custom_formats (name, description) VALUES ('Stereo or Mono Audio (local)', 'Local tweak. Stereo or mono audio with no surround or Atmos marker. Scored just below surround of the same tier; not a rejection on its own.');
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('Stereo or Mono Audio (local)', 'Stereo or Mono', 'release_title', 'all', 0, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('Stereo or Mono Audio (local)', 'Stereo or Mono', 'Local - Stereo or Mono');
INSERT INTO custom_format_conditions (custom_format_name, name, type, arr_type, negate, required) VALUES ('Stereo or Mono Audio (local)', 'Not Surround or Atmos', 'release_title', 'all', 1, 1);
INSERT INTO condition_patterns (custom_format_name, condition_name, regular_expression_name) VALUES ('Stereo or Mono Audio (local)', 'Not Surround or Atmos', 'Local - Surround or Atmos');

INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('1080p Efficient', 'Stereo or Mono Audio (local)', 'all', -900);
INSERT INTO quality_profile_custom_formats (quality_profile_name, custom_format_name, arr_type, score) VALUES ('2160p Efficient', 'Stereo or Mono Audio (local)', 'all', -900);
