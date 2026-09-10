import pandas as pd
from db_connection import get_connection


def run_query(query):
    conn = get_connection()

    try:
        return pd.read_sql_query(query, conn)
    finally:
        conn.close()


query = """
SELECT
    d.full_name AS driver_name,
    SUM(rr.points) AS total_points
FROM fact_race_result rr
JOIN dim_driver d
    ON rr.driver_id = d.driver_id
GROUP BY d.full_name
ORDER BY total_points DESC
LIMIT 10;
"""

result = run_query(query)

print(result)