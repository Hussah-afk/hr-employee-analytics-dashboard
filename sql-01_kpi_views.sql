CREATE VIEW IF NOT EXISTS vw_overall_kpis AS
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income
FROM hr_raw_clean;

CREATE VIEW IF NOT EXISTS vw_dept_summary AS
SELECT
    Department,
    COUNT(*) AS headcount,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct,
    ROUND(AVG(MonthlyIncome), 2) AS avg_monthly_income
FROM hr_raw_clean
GROUP BY Department
ORDER BY attrition_rate_pct DESC;

CREATE VIEW IF NOT EXISTS vw_attrition_drivers AS
SELECT
    OverTime,
    TenureBand,
    COUNT(*) AS headcount,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS attrition_rate_pct
FROM hr_raw_clean
GROUP BY OverTime, TenureBand
ORDER BY attrition_rate_pct DESC;


SELECT * FROM vw_overall_kpis;
SELECT * FROM vw_dept_summary;
