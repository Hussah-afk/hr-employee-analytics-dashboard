# HR Employee Analytics Dashboard

An end-to-end Business Intelligence and database analytics project built on the **IBM HR Analytics Employee Attrition** dataset (1,470 employees).

## Key Metrics
- **Total Headcount:** 1,470
- **Attrition Count:** 237
- **Overall Attrition Rate:** 16.12%
- **Average Monthly Income:** $6,502.93

## Department Highlights
- **Sales:** 446 headcount | 92 exits | **20.63%** attrition | $6,959.17 avg income
- **Human Resources:** 63 headcount | 12 exits | **19.05%** attrition | $6,654.51 avg income
- **Research & Development:** 961 headcount | 133 exits | **13.84%** attrition | $6,281.25 avg income

## Tech Stack & Pipeline
1. **Google Sheets** — data inspection, cleaning, and `AgeBand` / `TenureBand` feature engineering (`excel/hr_data_prep.xlsx`, `data/processed/hr_clean.csv`).
2. **SQLite (DB Browser for SQLite)** — relational storage (`sql/hr_analytics.db`) with reusable KPI views (`sql/01_kpi_views.sql`: `vw_overall_kpis`, `vw_dept_summary`, `vw_attrition_drivers`).
3. **Power BI Desktop** — interactive 3-page report (`powerbi/hr_dashboard.pbix`) using a dedicated `_Measures` table and custom sort columns.

## Dashboard Previews
### Executive Overview
![Executive Overview](assets/overview.png)

### Attrition Drivers
![Attrition Drivers](assets/attrition_drivers.png)

### Compensation & Demographics
![Compensation & Demographics](assets/compensation_demographics.png)

### Data Model
![Data Model](assets/data_model.png)