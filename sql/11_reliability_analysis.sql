-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- DNF / RELIABILITY ANALYSIS
-- =========================================================


-- 1. Most common race statuses
SELECT
    status,
    COUNT(*) AS total_results
FROM fact_race_result
WHERE status IS NOT NULL
GROUP BY status
ORDER BY total_results DESC;


-- 2. Drivers with most DNFs
SELECT
    d.full_name AS driver_name,
    COUNT(*) AS total_dnfs
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.status IS NOT NULL
  AND LOWER(rr.status) NOT IN ('finished', '+1 lap', '+2 laps', '+3 laps')
GROUP BY d.full_name
ORDER BY total_dnfs DESC
LIMIT 10;


-- 3. Constructor reliability
SELECT
    c.constructor_name,
    COUNT(*) AS total_races,
    COUNT(*) FILTER (
        WHERE rr.status IS NOT NULL
          AND LOWER(rr.status) NOT IN
              ('finished', '+1 lap', '+2 laps', '+3 laps')
    ) AS dnfs,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE rr.status IS NOT NULL
              AND LOWER(rr.status) NOT IN
                  ('finished', '+1 lap', '+2 laps', '+3 laps')
        ) / COUNT(*),
        2
    ) AS dnf_percentage
FROM fact_race_result rr
JOIN dim_constructor c
    ON rr.constructor_id = c.constructor_id
GROUP BY c.constructor_name
ORDER BY dnf_percentage DESC;


-- 4. DNF by season
SELECT
    r.season_year,
    COUNT(*) FILTER (
        WHERE rr.status IS NOT NULL
          AND LOWER(rr.status) NOT IN
              ('finished', '+1 lap', '+2 laps', '+3 laps')
    ) AS total_dnfs
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
GROUP BY r.season_year
ORDER BY r.season_year;