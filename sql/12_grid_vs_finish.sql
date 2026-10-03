-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- GRID VS FINISH ANALYSIS
-- =========================================================


-- 1. Average starting grid vs average finish
SELECT
    d.full_name AS driver_name,
    ROUND(AVG(rr.grid_position), 2) AS avg_grid_position,
    ROUND(AVG(rr.finish_position), 2) AS avg_finish_position
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.grid_position > 0
  AND rr.finish_position IS NOT NULL
GROUP BY d.full_name
ORDER BY avg_finish_position;


-- 2. Biggest average position gain
SELECT
    d.full_name AS driver_name,
    ROUND(
        AVG(rr.grid_position - rr.finish_position),
        2
    ) AS average_positions_gained
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.grid_position > 0
  AND rr.finish_position IS NOT NULL
GROUP BY d.full_name
ORDER BY average_positions_gained DESC
LIMIT 10;


-- 3. Biggest average position loss
SELECT
    d.full_name AS driver_name,
    ROUND(
        AVG(rr.grid_position - rr.finish_position),
        2
    ) AS average_positions_gained
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.grid_position > 0
  AND rr.finish_position IS NOT NULL
GROUP BY d.full_name
ORDER BY average_positions_gained ASC
LIMIT 10;


-- 4. Races with the biggest position gains
SELECT
    r.season_year,
    r.race_name,
    d.full_name AS driver_name,
    rr.grid_position,
    rr.finish_position,
    rr.grid_position - rr.finish_position AS positions_gained
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
WHERE rr.grid_position > 0
  AND rr.finish_position IS NOT NULL
ORDER BY positions_gained DESC
LIMIT 10;