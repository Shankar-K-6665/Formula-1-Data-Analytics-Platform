-- =========================================================
-- DRIVER WINS & PODIUM ANALYSIS
-- =========================================================

-- 1. Drivers with most wins
SELECT
    d.full_name AS driver_name,
    COUNT(*) AS total_wins
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.finish_position = 1
GROUP BY d.full_name
ORDER BY total_wins DESC;


-- 2. Drivers with most podiums
SELECT
    d.full_name AS driver_name,
    COUNT(*) AS total_podiums
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.finish_position <= 3
GROUP BY d.full_name
ORDER BY total_podiums DESC;


-- 3. Driver wins by season
SELECT
    r.season_year,
    d.full_name AS driver_name,
    COUNT(*) AS wins
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.finish_position = 1
GROUP BY
    r.season_year,
    d.full_name
ORDER BY
    r.season_year,
    wins DESC;