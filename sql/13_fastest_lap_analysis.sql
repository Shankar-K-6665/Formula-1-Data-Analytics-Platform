-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- FASTEST-LAP ANALYSIS
-- =========================================================


-- 1. Drivers with the most fastest laps
SELECT
    d.full_name AS driver_name,
    COUNT(*) AS fastest_laps
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.fastest_lap_number IS NOT NULL
GROUP BY d.full_name
ORDER BY fastest_laps DESC
LIMIT 10;


-- 2. Fastest lap speed by driver
SELECT
    d.full_name AS driver_name,
    ROUND(MAX(rr.fastest_lap_speed), 3) AS fastest_speed
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.fastest_lap_speed IS NOT NULL
GROUP BY d.full_name
ORDER BY fastest_speed DESC
LIMIT 10;


-- 3. Fastest lap by race
SELECT
    r.season_year,
    r.race_name,
    d.full_name AS driver_name,
    rr.fastest_lap_time,
    rr.fastest_lap_speed
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.fastest_lap_time IS NOT NULL
ORDER BY rr.fastest_lap_speed DESC
LIMIT 10;


-- 4. Fastest-lap performance by season
SELECT
    r.season_year,
    d.full_name AS driver_name,
    COUNT(*) AS fastest_laps,
    ROUND(MAX(rr.fastest_lap_speed), 3) AS fastest_speed
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.fastest_lap_number IS NOT NULL
GROUP BY
    r.season_year,
    d.full_name
ORDER BY
    r.season_year,
    fastest_laps DESC;