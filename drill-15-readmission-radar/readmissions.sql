WITH
    admissions AS (
        SELECT
            adm.patient_id,
            adm.admission_id,
            adm.admission_date,
            adm.discharge_date,
            LEAD (adm.admission_date) OVER (
                PARTITION BY
                    patient_id
                ORDER BY
                    admission_date
            ) AS next_admission
        FROM
            './drill-15-readmission-radar/inpatient_admissions.csv' adm
    ),
    readm AS (
        SELECT
            *,
            next_admission - discharge_date AS days_between,
            IF ((next_admission - discharge_date) <= 30, 1, 0) AS readmission
        FROM
            admissions
    )
SELECT
    ROUND(SUM(readmission) / COUNT(*) * 100) as readmission_rate
FROM
    readm