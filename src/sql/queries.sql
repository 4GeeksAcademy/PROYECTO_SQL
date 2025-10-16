-- PLEASE READ THIS BEFORE RUNNING THE EXERCISE

-- ⚠️ IMPORTANT: This SQL file may crash due to two common issues: comments and missing semicolons.

-- ✅ Suggestions:
-- 1) Always end each SQL query with a semicolon `;`
-- 2) Ensure comments are well-formed:
--    - Use `--` for single-line comments only
--    - Avoid inline comments after queries
--    - Do not use `/* */` multi-line comments, as they may break execution

-- -----------------------------------------------
-- queries.sql
-- Complete each mission by writing your SQL query
-- directly below the corresponding instruction
-- -----------------------------------------------

SELECT * FROM regions;
SELECT * FROM species;
SELECT * FROM climate;
SELECT * FROM observations;


-- MISSION 1
SELECT *
FROM observations
LIMIT 10;
-- Your query here;

-- MISSION 2
-- Your query here;
SELECT DISTINCT region_id
FROM observations;

-- MISSION 3
-- Your query here;
SELECT COUNT(DISTINCT species_id) 
FROM observations;


-- MISSION 4
-- Your query here;
SELECT COUNT(*)
FROM observations
WHERE region_id = 2;


-- MISSION 5
-- Your query here;
SELECT COUNT(*)
FROM observations
WHERE observation_date = '1998-08-08';

-- MISSION 6
-- Your query here;
SELECT region_id, COUNT(*) 
FROM observations
GROUP BY region_id
ORDER BY COUNT(*) DESC
LIMIT 1;


-- MISSION 7
-- Your query here;
SELECT species_id, COUNT(*) 
FROM observations
GROUP BY species_id
ORDER BY COUNT(*) DESC
LIMIT 5;

-- MISSION 8
-- Your query here;
SELECT species_id, COUNT(*) 
FROM observations
GROUP BY species_id
HAVING COUNT(*) < 5

-- MISSION 9
-- Your query here;
SELECT observer, COUNT(*)
FROM observations
GROUP BY observer
ORDER BY COUNT(*) DESC
LIMIT 3;

-- MISSION 10
-- Your query here;
SELECT observations.id, regions.name 
FROM observations
JOIN regions ON observations.region_id = regions.id;

-- 11. Scientific name of each species
SELECT observations.id, species.scientific_name
FROM observations
JOIN species ON observations.species_id = species.id;

-- 12. Most observed species per region
SELECT regions.name AS region, species.scientific_name, COUNT(*) AS total
FROM observations
JOIN species ON observations.species_id = species.id
JOIN regions ON observations.region_id = regions.id
GROUP BY region, species.scientific_name
ORDER BY region, total DESC;
