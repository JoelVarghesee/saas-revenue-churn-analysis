/* ============================================================
   QUESTION 2b: Churn Rate by Billing Cycle
   ============================================================
   Business question:
   Does billing cycle (Monthly vs Annual) significantly 
   impact retention?

   Approach:
   Group customers by billing_cycle, count total and churned 
   customers per group, compute churn rate. Sort highest 
   churn rate first.

   Source: subscriptions table (one row per customer)
   Output: 2 rows (Monthly, Annual), 4 columns
   
   Key findings:
   - Monthly: 60.51% churn (352 customers, 213 churned)
   - Annual: 40.32% churn (248 customers, 100 churned)
   - Spread: 20.19 percentage points (Monthly churns ~1.5x 
     more than Annual)
   
   Interpretation:
   Billing cycle is a meaningful retention signal — Annual 
   customers churn at roughly 2/3 the rate of Monthly. This is 
   consistent with the standard SaaS pattern: Annual contracts 
   create a 12-month commitment window during which even 
   dissatisfied customers cannot easily leave. The spread is 
   smaller than the plan-tier spread (48.51 pp), suggesting 
   plan is the stronger retention driver — but billing cycle 
   is still a 20+ pp lever. Worth investigating whether the 
   highest-risk segment is "Monthly Starter" customers, who 
   may compound both risk factors.
============================================================ */

SELECT 
    billing_cycle,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM subscriptions
GROUP BY billing_cycle
ORDER BY churn_rate_pct DESC;