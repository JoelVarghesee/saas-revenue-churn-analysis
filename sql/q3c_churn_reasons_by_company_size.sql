/* ============================================================
   QUESTION 3c: Top Churn Reasons by Company Size
   ============================================================
   Business question:
   Do churn reasons differ by company size?

   Approach:
   Group by both company_size and churn_reason, count customers
   per combination, sort by company_size then count descending.

   Source: subscriptions table (one row per customer)
   Output: 35 rows (5 company sizes × 7 reasons), 3 columns
   
   Key findings:
   - Smallest companies (1-10): financial drivers dominate 
     (Budget Cuts 20, Price Too High 16)
   - Mid-size segments (11-50, 51-200): mixed patterns, no 
     clean theme
   - Larger segments (201-500, 500+): no dominant reason; 
     small samples make conclusions weak (28 churners spread 
     across 7 reasons in 500+)
   
   Interpretation:
   Unlike the plan dimension (Q3b), company size does NOT 
   produce a clean segmentation of churn reasons. The data 
   shows no consistent "small vs large" pattern beyond the 
   small-company financial bias (which is expected).
   
   This is itself a valuable finding: plan-based retention 
   strategy is more actionable than size-based. The CFO 
   should NOT design retention investments by customer size 
   tier.
   
   Caveat: Plan and company_size are not correlated in this 
   dataset (a known data quirk), which may explain why size 
   shows weak patterns. In a real SaaS dataset with typical 
   plan-size correlation, this analysis might reveal sharper 
   patterns.
   
   Note: PostgreSQL sorts company_size alphabetically (1-10, 
   11-50, 201-500, 500+, 51-200), not numerically. A future 
   query polish would add a custom sort order.
============================================================ */

SELECT 
    company_size,
    churn_reason,
    COUNT(*) AS customer_count
FROM subscriptions
WHERE churn_reason IS NOT NULL
GROUP BY company_size, churn_reason
ORDER BY company_size, customer_count DESC;