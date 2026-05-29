/* ============================================================
   QUESTION 1a: Overall Churn Rate
   ============================================================
   Business question:
   What is CloudTask Pro's overall churn rate?

   Approach:
   Count total customers, count churned customers, compute the
   churn rate as a percentage.

   Source: subscriptions table (one row per customer)
   Output: 1 row, 3 columns
   
   Result: 600 total, 313 churned, 52.17% lifetime churn rate
============================================================ */

SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM subscriptions;