-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- SEASON-OVER-SEASON ANALYSIS
-- =========================================================


-- 1. Total points by season
SELECT
    r.season_year,
    SUM(rr.points) AS total_points,
    COUNT(DISTINCT r.race_id) AS total_races
FROM fact_race_result rr
JOIN dim_race r
    ON rr.race_id = r.race_id
GROUP BY r.season_year
ORDER BY r.season_year;


-- 2. Top driver of each season
WITH driver_season AS (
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
ranked AS (
    SELECT
        season_year,
        driver_name,
        total_points,
        RANK() OVER (
            PARTITION BY season_year
            ORDER BY total_points DESC
        ) AS rank_position
    FROM driver_season
)
SELECT
    season_year,
    driver_name,
    total_points
FROM ranked
WHERE rank_position = 1
ORDER BY season_year;


-- 3. Top constructor of each season
WITH constructor_season AS (
    SELECT
        r.season_year,
        c.constructor_name,
        SUM(rr.points) AS total_points
    FROM fact_race_result rr
    JOIN dim_race r
        ON rr.race_id = r.race_id
    JOIN dim_constructor c
        ON rr.constructor_id = c.constructor_id
    GROUP BY
        r.season_year,
        c.constructor_name
),
ranked AS (
    SELECT
        season_year,
        constructor_name,
        total_points,
        RANK() OVER (
            PARTITION BY season_year
            ORDER BY total_points DESC
        ) AS rank_position
    FROM constructor_season
)
SELECT
    season_year,
    constructor_name,
    total_points
FROM ranked
WHERE rank_position = 1
ORDER BY season_year;


-- 4. Year-over-year change in total points
WITH season_points AS (
    SELECT
        r.season_year,
        SUM(rr.points) AS total_points
    FROM fact_race_result rr
    JOIN dim_race r
        ON rr.race_id = r.race_id
    GROUP BY r.season_year
)
SELECT
    season_year,
    total_points,
    total_points
        - LAG(total_points) OVER (
            ORDER BY season_year
        ) AS points_change
FROM season_points
ORDER BY season_year;