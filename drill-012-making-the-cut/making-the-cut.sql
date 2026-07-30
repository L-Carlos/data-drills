WITH
    timings AS (
        SELECT
            (
                CASE
                    WHEN final < '03:00:00' THEN 'Sub 3:00'
                    WHEN final BETWEEN '03:00:00' AND '03:29:59'  THEN '3:00 - 3:30'
                    WHEN final BETWEEN '03:30:00' AND '03:59:59'  THEN '3:30 - 4:00'
                    WHEN final BETWEEN '04:00:00' AND '04:29:59'  THEN '4:00 - 4:30'
                    WHEN final BETWEEN '04:30:00' AND '04:59:59'  THEN '4:30 - 5:00'
                    WHEN final BETWEEN '05:00:00' AND '05:29:59'  THEN '5:00 - 5:30'
                    WHEN final BETWEEN '05:30:00' AND '05:59:59'  THEN '5:30 - 6:00'
                    ELSE '6:00+'
                END
            ) AS finish_band,
            COUNT(*) AS runners,
            (
                SELECT
                    COUNT(*)
                FROM
                    './drill-012-making-the-cut/marathon-data.csv'
            ) AS total
        FROM
            './drill-012-making-the-cut/marathon-data.csv'
        GROUP BY
            finish_band
    )
SELECT
    finish_band,
    runners,
    CONCAT(FLOOR(runners / total * 100)::int, '%') AS pct
FROM
    timings
ORDER BY
    runners