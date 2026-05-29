/* ============================================================
   QUESTION 4: CLV vs CAC by Plan
   ============================================================
   Business question:
   What is the CLV by plan, and how does it compare to CAC?
   Which plans are most/least profitable?

   Approach:
   Use a CTE to compute per-plan metrics (total, churned, ARPU,
   monthly churn, CLV). Then layer on blended CAC and compute
   the CLV:CAC ratio.

   Methodology notes:
   - Monthly churn approximated as lifetime_churn / 48 months
     (simple division; not exponential decay)
   - CLV uses revenue, not gross margin (overstates true CLV)
   - CAC is blended across all months and plans (no plan-level 
     attribution available in source data)

   Source: subscriptions and monthly_revenue tables
   Output: 4 rows (one per plan), 8 columns
   
   Key findings:
   - Enterprise CLV: $651,271 | CLV:CAC ratio = 3,255:1
   - Business CLV: $151,696 | CLV:CAC ratio = 758:1
   - Professional CLV: $49,728 | CLV:CAC ratio = 249:1
   - Starter CLV: $14,674 | CLV:CAC ratio = 73:1
   - All plans clear the 3:1 industry benchmark
   - Enterprise is ~44x more profitable per acquisition dollar
     than Starter
   
   Interpretation:
   Every plan is profitable on unit economics, but the gap 
   between plans is enormous. Enterprise customers return 44x 
   more lifetime value per acquisition dollar than Starter. 
   This gap holds even after acknowledging that real Enterprise 
   CAC is higher than blended (sales cycle, AE comp) and that 
   true CLV would use gross margin not revenue.
   
   Strategic recommendation (synthesis of Q2, Q3, Q4):
   - Acquisition: bias growth investment toward Business and 
     Enterprise plans (10-44x better unit economics)
   - Retention: invest in support quality across all plans 
     (Poor Support appears in every plan's top reasons; 
     fully controllable, fast to improve)
   - Pricing: do NOT cut Starter prices to address the most-
     cited churn reason. The revenue damage from cutting 
     prices on 287 non-churning customers outweighs the 
     potential retention gain.
   
   Caveats:
   - Blended CAC understates true Enterprise CAC by ~5-10x in 
     typical SaaS economics; even with that adjustment, 
     Enterprise remains the strongest plan
   - 48-month horizon caps CLV; real lifetime is longer for 
     low-churn segments (Enterprise impact understated)
   - CLV uses ARPU not gross margin; real profitability is 
     70-85% of computed values
============================================================ */

WITH plan_metrics AS (
    SELECT 
        plan,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) AS churned_customers,
        ROUND(AVG(monthly_revenue)::numeric, 2) AS arpu,
        ROUND(
            (SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) * 1.0 / COUNT(*)) / 48,
            4
        ) AS monthly_churn_rate,
        ROUND(
            (AVG(monthly_revenue) /
            ((SUM(CASE WHEN churned = TRUE THEN 1 ELSE 0 END) * 1.0 / COUNT(*)) / 48)
            )::numeric,
            2
        ) AS clv
    FROM subscriptions
    GROUP BY plan
)
SELECT 
    plan,
    total_customers,
    churned_customers,
    arpu,
    monthly_churn_rate,
    clv,
    (SELECT ROUND(AVG(customer_acquisition_cost)::numeric, 2) FROM monthly_revenue) AS blended_cac,
    ROUND(
        clv / (SELECT AVG(customer_acquisition_cost)::numeric FROM monthly_revenue),
        2
    ) AS clv_to_cac_ratio
FROM plan_metrics
ORDER BY clv_to_cac_ratio DESC;