INSERT INTO ocean_basin (name, species_count)
SELECT habitat, COUNT(*)
FROM species
GROUP BY habitat;