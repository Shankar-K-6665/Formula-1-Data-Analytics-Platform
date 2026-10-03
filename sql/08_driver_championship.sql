-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- DRIVER CHAMPIONSHIP ANALYSIS
-- =========================================================


-- 1. Overall Driver Championship Standings
SELECT
    d.full_name AS driver_name,
    SUM(rr.points) AS total_points,
    COUNT(*) FILTER (
        WHERE rr.finish_position = 1
    ) AS wins,
    COUNT(*) FILTER (
        WHERE rr.finish_position <= 3
    ) AS podiums
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
GROUP BY d.full_name
ORDER BY total_points DESC;


-- 2. Driver Championship by Season
SELECT
    r.season_year,
    d.full_name AS driver_name,
    SUM(rr.points) AS total_points,
    COUNT(*) FILTER (
        WHERE rr.finish_position = 1
    ) AS wins,
    COUNT(*) FILTER (
        WHERE rr.finish_position <= 3
    ) AS podiums
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
GROUP BY
    r.season_year,
    d.full_name
ORDER BY
    r.season_year,
    total_points DESC;


-- 3. Championship Winner of Each Season
WITH driver_standings AS (
    SELECT
        r.season_year,
        d.full_name AS driver_name,
        SUM(rr.points) AS total_points
    FROM fact_race_result rr
    JOIN dim_race r
        ON rr.race_id = r.race_id
    JOIN dim_driver d
        ON rr.driver_id = d.driver_id
    GROUP BY
        r.season_year,
        d.full_name
),
ranked_drivers AS (
    SELECT
        season_year,
        driver_name,
        total_points,
        RANK() OVER (
            PARTITION BY season_year
            ORDER BY total_points DESC
        ) AS championship_rank
    FROM driver_standings
)
SELECT
    season_year,
    driver_name,
    total_points
FROM ranked_drivers
WHERE championship_rank = 1
ORDER BY season_year;