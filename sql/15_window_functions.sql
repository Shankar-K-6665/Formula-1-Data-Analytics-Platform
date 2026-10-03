-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- SQL WINDOW FUNCTIONS
-- =========================================================


-- 1. Rank drivers by total career points
WITH driver_points AS (
    SELECT
        d.full_name AS driver_name,
        SUM(rr.points) AS total_points
    FROM fact_race_result rr
    JOIN dim_driver d
        ON rr.driver_id = d.driver_id
    GROUP BY d.full_name
)
SELECT
    driver_name,
    total_points,
    RANK() OVER (
        ORDER BY total_points DESC
    ) AS championship_rank
FROM driver_points
ORDER BY championship_rank;


-- 2. Rank drivers within each season
WITH driver_season_points AS (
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
)
SELECT
    season_year,
    driver_name,
    total_points,
    RANK() OVER (
        PARTITION BY season_year
        ORDER BY total_points DESC
    ) AS season_rank
FROM driver_season_points
ORDER BY
    season_year,
    season_rank;


-- 3. Driver points compared with previous season
WITH driver_season_points AS (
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
)
SELECT
    season_year,
    driver_name,
    total_points,
    LAG(total_points) OVER (
        PARTITION BY driver_name
        ORDER BY season_year
    ) AS previous_season_points,
    total_points
        - LAG(total_points) OVER (
            PARTITION BY driver_name
            ORDER BY season_year
        ) AS points_change
FROM driver_season_points
ORDER BY
    driver_name,
    season_year;


-- 4. Running total of driver career points
WITH driver_race_points AS (
    SELECT
        r.season_year,
        r.race_date,
        r.race_id,
        d.full_name AS driver_name,
        rr.points
    FROM fact_race_result rr
    JOIN dim_race r
        ON rr.race_id = r.race_id
    JOIN dim_driver d
        ON rr.driver_id = d.driver_id
)
SELECT
    season_year,
    race_date,
    driver_name,
    points,
    SUM(points) OVER (
        PARTITION BY driver_name
        ORDER BY race_date, race_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS career_running_points
FROM driver_race_points
ORDER BY
    driver_name,
    race_date,
    race_id;