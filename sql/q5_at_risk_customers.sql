/* ============================================================
   QUESTION 5: At-Risk Customer Identification
   ============================================================
   Business question:
   Identify currently-active customers who show warning signs 
   of imminent churn, based on feature usage and NPS.

   Approach (two-step methodology):
   
   STEP 1: Validate the hypothesis (Q5a)
   Compared average feature usage and NPS between churned and 
   active customers. Found dramatic separation:
   - Churned: 27.45% usage, NPS 3.04
   - Active: 55.02% usage, NPS 5.81
   The signals are strongly predictive.
   
   STEP 2: Apply the threshold (Q5b) 
   Using the "Balanced" SaaS-standard at-risk definition:
   feature_usage_pct < 30 OR nps_score <= 4
   
   Why OR (not AND): customers churn via two independent paths
   - Disengaged (low usage)
   - Dissatisfied (low NPS)
   Requiring both would miss real churners.

   Source: subscriptions table (one row per customer)
   Output: 1 row, 3 columns
   
   Key findings:
   - 121 active customers flagged as at-risk
   - $129,576 in at-risk MRR
   - $1,554,917 in at-risk ARR
   - At-risk customers represent ~44% of total active ARR
   - Warning-sign incidence rate among active base: 42%
     (121 of 287 active customers)
   
   Interpretation:
   This is the most actionable finding of the entire 
   analysis. $1.55M in annual recurring revenue sits with 
   customers who behaviorally resemble past churners.
   
   Calibrated framing: these customers SHOW warning signs, 
   not "will churn." Some will recover; others not on the 
   list may still churn for reasons unrelated to usage/NPS 
   (Company Closed, Budget Cuts).
   
   Recommended actions:
   1. Customer Success: outreach to all 121 to surface 
      issues before cancellation
   2. Product: investigate which features the at-risk 
      cohort isn't using - is there an onboarding gap?
   3. Pricing/Discounts: targeted retention offers for 
      high-MRR at-risk customers (focus where dollars 
      concentrate)
   
   Tie back to earlier findings:
   - The "Poor Support" finding from Q3 may explain the low 
     NPS scores in this cohort
   - The Business plan finding from Q3 (Missing Features) 
     may explain the low feature usage scores
   - Both insights argue for product/support investment 
     over price-based interventions
============================================================ */

SELECT 
    COUNT(*) AS at_risk_customer_count,
    ROUND(SUM(monthly_revenue)::numeric, 2) AS at_risk_mrr,
    ROUND((SUM(monthly_revenue) * 12)::numeric, 2) AS at_risk_arr
FROM subscriptions
WHERE churned = FALSE 
  AND (feature_usage_pct < 30 OR nps_score <= 4);