/* ============================================================
   QUESTION 1b: Monthly Churn Rate Trend
   ============================================================
   Business question:
   How has the monthly churn rate trended over the past 4 years?

   Approach:
   Pull the pre-calculated monthly_churn_rate_pct from the
   monthly_revenue table, sorted chronologically. Add year for
   visual grouping while scanning the trend.

   Source: monthly_revenue table (one row per month)
   Output: 48 rows, 3 columns
   
   Interpretation:
   Monthly churn ended 2025 at 1.42%, capping a multi-year 
   stabilization. After volatile launch-period churn in 2022 
   (peaks of 10-20% as the small customer base amplified 
   individual losses), churn settled into the 3-5% range from 
   2023 onward — within healthy bounds for SMB SaaS. 2025 showed
   moderate volatility (3-6% range) but ended on a strong note.
   Business is currently healthy on this metric; recommend 
   investigating higher-churn months of 2025 to confirm normal
   variation vs emerging issues.
============================================================ */

SELECT 
    month,
    EXTRACT(YEAR FROM month) AS year,
    monthly_churn_rate_pct
FROM monthly_revenue
ORDER BY month;