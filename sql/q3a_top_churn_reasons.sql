/* ============================================================
   QUESTION 3a: Top 3 Churn Reasons Overall
   ============================================================
   Business question:
   What are the top 3 reasons customers churn?

   Approach:
   Filter to customers who churned (churn_reason is not NULL),
   group by reason, count customers per reason, sort descending,
   take the top 3.

   Source: subscriptions table (one row per customer)
   Output: 3 rows, 2 columns
   
   Key findings:
   - #1: Budget Cuts (53 customers) — uncontrollable
   - #2: Price Too High (51 customers) — controllable
   - #3: Company Closed (48 customers) — uncontrollable
   - Top 3 are extremely tight (5-point spread, 53 to 48)
   - 66% of top-3 churn is uncontrollable (Budget Cuts + 
     Company Closed); only 34% is pricing-driven
   
   Interpretation:
   The most-cited reasons are dominated by customer-side 
   factors CloudTask Pro cannot influence. Pricing is the 
   single largest controllable lever in the top 3. However, 
   self-reported churn reasons skew toward socially acceptable 
   answers — "budget cuts" is often easier for a customer to 
   say than "we didn't like the product." Recommend pairing 
   this self-report data with engagement signals (Q5: 
   feature usage, NPS) to triangulate the real drivers. 
   Also worth examining whether top reasons differ by plan 
   (Q3b) and company size (Q3c).
============================================================ */

SELECT 
    churn_reason,
    COUNT(*) AS customer_count
FROM subscriptions
WHERE churn_reason IS NOT NULL
GROUP BY churn_reason
ORDER BY customer_count DESC
LIMIT 3;