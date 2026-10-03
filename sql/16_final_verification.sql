-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- FINAL DATABASE VERIFICATION
-- =========================================================


-- 1. Check table row counts
SELECT 'dim_driver' AS table_name, COUNT(*) AS row_count
FROM dim_driver

UNION ALL

SELECT 'dim_constructor', COUNT(*)
FROM dim_constructor

UNION ALL

SELECT 'dim_circuit', COUNT(*)
FROM dim_circuit

UNION ALL

SELECT 'dim_season', COUNT(*)
FROM dim_season

UNION ALL

SELECT 'dim_race', COUNT(*)
FROM dim_race

UNION ALL

SELECT 'fact_race_result', COUNT(*)
FROM fact_race_result;


-- 2. Check duplicate race results
SELECT
    COUNT(*) AS duplicate_groups
FROM (
    SELECT
        race_id,
        driver_id
    FROM fact_race_result
    GROUP BY race_id, driver_id
    HAVING COUNT(*) > 1
) duplicates;


-- 3. Check missing drivers
SELECT
    COUNT(*) AS missing_drivers
FROM fact_race_result rr
LEFT JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE d.driver_id IS NULL;


-- 4. Check missing constructors
SELECT
    COUNT(*) AS missing_constructors
FROM fact_race_result rr
LEFT JOIN dim_constructor c
    ON rr.constructor_id = c.constructor_id
WHERE c.constructor_id IS NULL;


-- 5. Check missing races
SELECT
    COUNT(*) AS missing_races
FROM fact_race_result rr
LEFT JOIN dim_race r
    ON rr.race_id = r.race_id
WHERE r.race_id IS NULL;


-- 6. Check NULL points
SELECT
    COUNT(*) AS null_points
FROM fact_race_result
WHERE points IS NULL;


-- 7. Check NULL finish positions
SELECT
    COUNT(*) AS null_finish_positions
FROM fact_race_result
WHERE finish_position IS NULL;


-- 8. Check invalid points
SELECT
    COUNT(*) AS invalid_points
FROM fact_race_result
WHERE points < 0;


-- 9. Check invalid grid positions
SELECT
    COUNT(*) AS invalid_grid_positions
FROM fact_race_result
WHERE grid_position < 0;


-- 10. Check invalid finish positions
SELECT
    COUNT(*) AS invalid_finish_positions
FROM fact_race_result
WHERE finish_position < 0;