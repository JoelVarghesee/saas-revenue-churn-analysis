/* ============================================================
   QUESTION 2a: Churn Rate by Plan
   ============================================================
   Business question:
   Which subscription plan has the highest churn rate?

   Approach:
   Group customers by plan, count total and churned customers
   per plan, compute churn rate as a percentage. Sort highest
   churn rate first.

   Source: subscriptions table (one row per customer)
   Output: 4 rows (one per plan), 4 columns
   
   Key findings:
   - Starter:      70.51% (217 customers, 153 churned) — highest
   - Professional: 47.98% (173 customers, 83 churned)
   - Business:     41.25% (160 customers, 66 churned)
   - Enterprise:   22.00% (50 customers, 11 churned)  — lowest
   - Spread: 48.51 percentage points (Starter churns at ~3.2x 
     the rate of Enterprise)
   
   Interpretation:
   The Starter plan churns at ~3x the rate of Enterprise, 
   consistent with the SaaS pattern where smaller customers 
   have lower switching costs. Starter holds 36% of the 
   customer base, so this is not a fringe issue. Whether the 
   Starter tier is a strategic problem or an acceptable funnel 
   depends on its unit economics (see Q4: CLV vs CAC by plan).
============================================================ */

SELECT 
    plan,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM subscriptions
GROUP BY plan
ORDER BY churn_rate_pct DESC;