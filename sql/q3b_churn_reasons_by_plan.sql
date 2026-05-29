/* ============================================================
   QUESTION 3b: Top Churn Reasons by Plan
   ============================================================
   Business question:
   Do churn reasons differ by plan type?

   Approach:
   Group by both plan and churn_reason, count customers per
   combination, sort by plan then count descending. No LIMIT
   so we see all 28 combinations.

   Source: subscriptions table (one row per customer)
   Output: 28 rows (up to 4 plans × 7 reasons), 3 columns
   
   Key findings:
   - Starter & Professional: top reasons are Price Too High 
     and Budget Cuts (financial drivers)
   - Business: top reason is Missing Features, followed by 
     No Longer Needed and Poor Support (product/service drivers)
   - Enterprise: top reasons are Company Closed and No Longer 
     Needed (external drivers; n=11 only — directional)
   
   Interpretation:
   The reason customers churn varies systematically by plan, 
   suggesting that a single retention strategy is the wrong 
   approach. Starter and Professional customers leave for 
   financial reasons (price sensitivity, budget cuts), while 
   Business customers leave for product reasons (missing 
   features, poor support). Enterprise churn is small and 
   largely externally-driven, making it the least actionable 
   segment. 
   
   Recommended actions by segment:
   - Starter / Professional: pricing strategy, payment 
     flexibility, retention discounts
   - Business: product roadmap investment, support quality
   - Enterprise: monitor Switched Competitor signal only
   
   Caveat: Enterprise findings based on n=11 churned customers; 
   directional only.
============================================================ */

SELECT 
    plan,
    churn_reason,
    COUNT(*) AS customer_count
FROM subscriptions
WHERE churn_reason IS NOT NULL
GROUP BY plan, churn_reason
ORDER BY plan, customer_count DESC;