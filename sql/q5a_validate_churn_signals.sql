/* ============================================================
   QUESTION 5a: Validate Churn Signals (Usage & NPS)
   ============================================================
   Business question:
   Do feature usage and NPS actually differ between churned 
   and active customers? (Validate the hypothesis before 
   building an at-risk scoring system.)

   Approach:
   Group customers by churn status, average their feature 
   usage and NPS, compare the two groups.

   Source: subscriptions table (one row per customer)
   Output: 2 rows (active vs churned), 4 columns
   
   Key findings:
   - Active customers: 55.02% feature usage, NPS 5.81
   - Churned customers: 27.45% feature usage, NPS 3.04
   - Feature usage gap: 27.57 percentage points (churners 
     use features at half the rate of stayers)
   - NPS gap: 2.77 points (churners squarely in detractor 
     territory)
   
   Interpretation:
   The hypothesis holds strongly. Both feature usage and NPS 
   show dramatic separation between churned and active 
   customers. Churners exhibited clearly different behavior 
   *before* they left, meaning these same signals can be used 
   today to identify likely future churners among the 
   currently-active customer base.
   
   The gap between groups defines a natural threshold range:
   - Feature usage below ~30%: at-risk territory
   - NPS at or below 4: at-risk territory
   
   Next step (Q5b): Apply thresholds to active customers to 
   estimate the current at-risk population.
============================================================ */

SELECT 
    churned,
    COUNT(*) AS customer_count,
    ROUND(AVG(feature_usage_pct)::numeric, 2) AS avg_feature_usage,
    ROUND(AVG(nps_score)::numeric, 2) AS avg_nps
FROM subscriptions
GROUP BY churned;