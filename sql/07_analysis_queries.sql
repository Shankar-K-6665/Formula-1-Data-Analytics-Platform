-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- SQL ANALYSIS QUERIES
-- =========================================================


-- 1. Top 10 drivers by total points
SELECT
    d.full_name AS driver_name,
    SUM(rr.points) AS total_points
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
GROUP BY d.full_name
ORDER BY total_points DESC
LIMIT 10;


-- 2. Top 10 constructors by total points
SELECT
    c.constructor_name,
    SUM(rr.points) AS total_points
FROM fact_race_result rr
JOIN dim_constructor c
    ON rr.constructor_id = c.constructor_id
GROUP BY c.constructor_name
ORDER BY total_points DESC
LIMIT 10;


-- 3. Number of races in each season
SELECT
    s.season_year,
    COUNT(r.race_id) AS total_races
FROM dim_race r
JOIN dim_season s
    ON r.season_year = s.season_year
GROUP BY s.season_year
ORDER BY s.season_year;


-- 4. Top 10 drivers by race wins
SELECT
    d.full_name AS driver_name,
    COUNT(*) AS total_wins
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.finish_position = 1
GROUP BY d.full_name
ORDER BY total_wins DESC
LIMIT 10;


-- 5. Top 10 drivers by average finish position
SELECT
    d.full_name AS driver_name,
    ROUND(AVG(rr.finish_position), 2) AS average_finish_position
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.finish_position IS NOT NULL
GROUP BY d.full_name
ORDER BY average_finish_position ASC
LIMIT 10;