-- =====================================================
-- F1 ANALYTICS - DATA QUALITY CHECKS
-- =====================================================

-- 1. Check total race results
SELECT COUNT(*) AS total_results
FROM fact_race_result;


-- 2. Check duplicate race results
SELECT
    race_id,
    driver_id,
    COUNT(*) AS duplicate_count
FROM fact_race_result
GROUP BY race_id, driver_id
HAVING COUNT(*) > 1;


-- 3. Check missing driver relationships
SELECT COUNT(*) AS missing_drivers
FROM fact_race_result f
LEFT JOIN dim_driver d
    ON f.driver_id = d.driver_id
WHERE d.driver_id IS NULL;


-- 4. Check missing constructor relationships
SELECT COUNT(*) AS missing_constructors
FROM fact_race_result f
LEFT JOIN dim_constructor c
    ON f.constructor_id = c.constructor_id
WHERE c.constructor_id IS NULL;


-- 5. Check missing race relationships
SELECT COUNT(*) AS missing_races
FROM fact_race_result f
LEFT JOIN dim_race r
    ON f.race_id = r.race_id
WHERE r.race_id IS NULL;


-- 6. Check NULL points
SELECT COUNT(*) AS null_points
FROM fact_race_result
WHERE points IS NULL;


-- 7. Check NULL finish positions
SELECT COUNT(*) AS null_finish_positions
FROM fact_race_result
WHERE finish_position IS NULL;