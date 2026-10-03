-- =========================================================
-- FORMULA 1 ANALYTICS PLATFORM
-- CONSTRUCTOR CHAMPIONSHIP ANALYSIS
-- =========================================================


-- 1. Overall Constructor Championship Standings
SELECT
    c.constructor_name,
    SUM(rr.points) AS total_points,
    COUNT(*) FILTER (
        WHERE rr.finish_position = 1
    ) AS wins,
    COUNT(*) FILTER (
        WHERE rr.finish_position <= 3
    ) AS podiums
FROM fact_race_result rr
JOIN dim_constructor c
    ON rr.constructor_id = c.constructor_id
GROUP BY c.constructor_name
ORDER BY total_points DESC;


-- 2. Constructor Championship by Season
SELECT
    r.season_year,
    c.constructor_name,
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
JOIN dim_constructor c
    ON rr.constructor_id = c.constructor_id
GROUP BY
    r.season_year,
    c.constructor_name
ORDER BY
    r.season_year,
    total_points DESC;


-- 3. Constructor Championship Winner of Each Season
WITH constructor_standings AS (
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
ranked_constructors AS (
    SELECT
        season_year,
        constructor_name,
        total_points,
        RANK() OVER (
            PARTITION BY season_year
            ORDER BY total_points DESC
        ) AS championship_rank
    FROM constructor_standings
)
SELECT
    season_year,
    constructor_name,
    total_points
FROM ranked_constructors
WHERE championship_rank = 1
ORDER BY season_year;