WITH
    last_response AS (
        SELECT
            Email,
            Satisfaction
        FROM
            './drill-014-final-form/employee_satisfaction_survey.csv'
        QUALIFY
            ROW_NUMBER() OVER (
                PARTITION BY
                    Email
                ORDER BY
                    Timestamp DESC
            ) = 1
    )
SELECT
    Satisfaction,
    COUNT(*) AS responses
FROM
    last_response
GROUP BY
    Satisfaction
ORDER BY
    Satisfaction