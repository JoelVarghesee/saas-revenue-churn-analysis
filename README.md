# CloudTask Pro — SaaS Churn & Revenue Analysis

Analyzed four years of SaaS customer data to identify $1.55M in at-risk revenue across 121 customers — using Python for data cleaning, PostgreSQL for analysis, and Power BI for executive visualization.

![CloudTask Pro Dashboard](images/dashboard_overview.png)

## Business Context

CloudTask Pro is a B2B SaaS company selling project management software. Since launching in January 2022, the company has acquired 600 customers across four subscription tiers (Starter, Professional, Business, Enterprise). The board has raised concerns about a high churn rate and asked for a clear picture of revenue trends, customer retention, and churn drivers before the upcoming quarterly meeting.

**Stakeholder:** CFO, preparing for the board meeting.

**Decision the analysis supports:** Where to direct retention investment and which customer segments to prioritize for growth.

**Time period:** January 2022 – December 2025 (48 months).

## Key Findings

**1. Overall Churn Rate: 52.17% lifetime / ~1.5% monthly**
313 of 600 customers churned across the 4-year window. While the lifetime figure sounds alarming, the equivalent monthly rate is within healthy bounds for SMB SaaS. The business stabilized in 2023 and ended 2025 at 1.42% monthly churn.

**2. Plan Tier Is the Biggest Retention Lever (48.51pp spread)**
Starter customers churn at 70.51%, while Enterprise churn at 22.00% — a 3.2x difference. Plan tier is a stronger predictor of retention than billing cycle (Monthly 60.51% vs Annual 40.32%, 20.19pp spread).

**3. Churn Reasons Vary Systematically by Plan**
Starter and Professional customers leave for **financial reasons** (Price Too High, Budget Cuts). Business customers leave for **product reasons** (Missing Features, Poor Support). Enterprise churn is largely **external** (Company Closed). A one-size-fits-all retention strategy would fail.

**4. Enterprise Is 44x More Profitable Than Starter Per Acquisition Dollar**
CLV:CAC ratios: Enterprise (3,255:1), Business (758:1), Professional (249:1), Starter (73:1). Even with blended CAC favoring Starter, Enterprise dominates on unit economics by orders of magnitude.

**5. $1.55M in Annual Revenue Is Currently At Risk**
121 active customers (42% of the active base) show the same warning signs that previous churners exhibited — low feature usage (<30%) or low NPS (≤4). These customers represent $1,554,917 in annualized recurring revenue, roughly 44% of total ARR.

## Tech Stack

| Tool | Role |
|---|---|
| **Python (pandas)** | Data cleaning, type conversion, validation |
| **PostgreSQL** | Relational data storage; primary analysis engine |
| **SQL** | Querying, aggregations, CTEs, multi-table joins |
| **Power BI** | Executive dashboard and interactive visualization |
| **Jupyter Notebook** | Data exploration and cleaning workflow |
| **pgAdmin** | Database administration and SQL query development |
| **DAX** | Power BI calculated measures (CLV, At-Risk ARR) |

## Methodology

The analysis followed five phases, each documented in code and notes:

### 1. Data Exploration

Loaded both source CSV files into pandas. Inspected schema, row counts, data types, missing value patterns, and value distributions. Surfaced data quality issues including Excel date-corruption in the `company_size` column (`Nov-50` → `11-50`, `10-Jan` → `1-10`), date columns stored as text, and a one-month timing offset between the `subscriptions` and `monthly_revenue` files.

### 2. Data Cleaning

Fixed Excel corruption via dictionary replacement. Converted date columns to proper `datetime` types. Converted Yes/No fields to booleans. Validated cleaning by comparing aggregates before and after. Saved cleaned CSVs to `data/clean/` while preserving raw originals untouched in `data/raw/`.

### 3. Database Load

Created a dedicated PostgreSQL database (`cloudtask_pro`). Connected from Python via SQLAlchemy + psycopg2. Loaded both cleaned tables using `df.to_sql()` with explicit type re-application. Verified row counts and data integrity post-load.

### 4. SQL Analysis

Ten annotated SQL queries answering the four required business questions plus a bonus at-risk customer analysis. Each query is documented in `sql/` with:

- Business question being answered
- Approach and methodology notes
- Source tables and output shape
- Key findings and business interpretation
- Caveats and limitations

SQL concepts used: aggregations with conditional logic (`SUM(CASE WHEN…)`), multi-column grouping, subqueries, CTEs, type casting, and combined filtering with proper AND/OR precedence.

### 5. Visualization (Power BI)

Connected Power BI directly to PostgreSQL via the native connector. Built 8 visuals across 4 zones: KPI header (5 cards), monthly trend (line chart), segmentation (2 bar charts for plan and billing cycle), and strategic insights (CLV:CAC by plan, top churn reasons, executive insights panel). Custom DAX measures for CLV, At-Risk Customers, At-Risk ARR. Consistent design system applied across all visuals.

### Methodological Choices and Caveats

- **CLV formula:** Used `ARPU ÷ monthly churn rate`, with monthly churn approximated as `lifetime_churn ÷ 48 months`. This is a simplified approach (not exponential decay) acceptable for portfolio-level analysis.
- **CAC:** Used blended monthly CAC across all plans. Plan-specific CAC was not available in source data.
- **NRR:** Not computed; the dataset lacks expansion event data (the `upgraded` flag has no date or dollar amount).
- **CLV uses revenue, not gross margin.** Real-world unit economics would be 70-85% of computed values.
- **Censoring:** Customer lifespan is computed from `1 ÷ monthly churn rate`, which implicitly handles right-censoring by assuming a constant churn hazard.

## Repository Structure

```
saas_revenue_churn_analysis/
│
├── data/
│   ├── raw/                              # Original CSVs (never modified)
│   │   ├── monthly_revenue.csv
│   │   └── subscriptions.csv
│   └── clean/                            # Cleaned, typed, validated CSVs
│       ├── monthly_revenue_clean.csv
│       └── subscriptions_clean.csv
│
├── sql/                                  # 10 annotated SQL deliverables
│   ├── q1a_overall_churn_rate.sql
│   ├── q1b_monthly_churn_trend.sql
│   ├── q2a_churn_by_plan.sql
│   ├── q2b_churn_by_billing_cycle.sql
│   ├── q3a_top_churn_reasons.sql
│   ├── q3b_churn_reasons_by_plan.sql
│   ├── q3c_churn_reasons_by_company_size.sql
│   ├── q4_clv_vs_cac_by_plan.sql
│   ├── q5a_validate_churn_signals.sql
│   └── q5_at_risk_customers.sql
│
├── dashboard/                            # Power BI deliverable
│   └── cloudtask_pro_dashboard.pbix
│
├── images/                               # Documentation assets
│   └── dashboard_overview.png
│
├── 01_data_exploration.ipynb             # Python: initial inspection
├── 02_data_cleaning.ipynb                # Python: cleaning logic
├── 03_load_to_postgres.ipynb             # Python: database load
│
└── README.md                             # You are here
```

## Recommendations

Based on the analysis, three strategic actions emerge — in priority order:

### 1. Customer Success Outreach to the 121 At-Risk Customers (This Quarter)

The 121 customers showing churn warning signs represent $1.55M in annualized recurring revenue — 44% of the total active base ARR. The single highest-ROI action is a coordinated retention outreach: phone calls, account reviews, targeted offers. Even saving 30-40% of this cohort would protect $500K+ in ARR. Cost of action: low (existing CS team capacity). Time to impact: immediate.

### 2. Invest in Support Quality (Cross-Plan Retention)

"Poor Support" appears in every plan's top churn reasons. Unlike pricing (which damages revenue from non-churners) or product features (which take 6-12 months to ship), support quality can be improved in weeks via staffing, training, and SLAs. This is the most controllable, fastest, lowest-cost retention lever — and it cuts across all customer segments.

### 3. Reallocate Acquisition Spend Toward Business and Enterprise Plans

Enterprise customers return 44x more lifetime value per acquisition dollar than Starter (CLV:CAC ratio 3,255:1 vs 73:1). Even adjusting for the higher real-world cost of selling to Enterprise (~5-10x the blended CAC), the unit economics still favor higher-tier acquisition by an order of magnitude. Marketing and sales investment should bias toward Business and Enterprise targeting.

### Actions Explicitly Not Recommended

- **Do not cut Starter prices** to address the "Price Too High" churn reason. Lowering prices for the entire Starter base (217 customers) to retain a fraction of price-sensitive churners is net revenue-negative. Targeted retention discounts for individual at-risk Starters are acceptable; broad pricing cuts are not.
- **Do not invest heavily in retention for Enterprise.** Enterprise churn is small (n=11) and largely driven by external factors (Company Closed). Retention spend would have low marginal ROI relative to other segments.

## Caveats and Limitations

This analysis was conducted on a synthetic dataset for portfolio purposes. Several methodological constraints apply:

- **Synthetic data quirks.** The relationship between `plan` and `seats` does not behave like real SaaS (e.g., Starter customers can have 297 seats). Plan-based analyses are reliable; size-based analyses (Q3c) showed weak segmentation likely due to this artifact.

- **Blended CAC.** The dataset provides only monthly CAC, not per-plan or per-channel CAC. Plan-level CLV:CAC ratios use blended CAC and would change with real attribution data (Enterprise CAC is typically 5-10x higher than blended in real SaaS).

- **CLV uses ARPU, not gross margin.** Real-world unit economics would be 70-85% of the computed values. Directional conclusions hold; absolute dollars do not.

- **Monthly churn approximation.** Monthly churn rate is computed as `lifetime_churn ÷ 48 months` (simple division), not via exponential decay. This is acceptable for ranking and comparison but slightly underestimates monthly churn for low-churn segments.

- **NRR not computable.** Net Revenue Retention requires expansion event data (upgrade dates and dollar amounts). The dataset's `upgraded` column is a Yes/No flag without timing or amount, so true NRR cannot be calculated. Net New MRR computed instead, with this limitation noted.

- **Self-reported churn reasons.** Customers who churn for product or experience issues often cite socially acceptable reasons ("Budget Cuts," "Company Closed"). The 66% of top-3 reasons that are "uncontrollable" should be interpreted with caution; behavioral signals (feature usage, NPS) likely reflect the underlying drivers more accurately than self-report.

- **Causality vs. correlation.** All findings are correlational. We observe that low feature usage and low NPS strongly correlate with churn, but we cannot prove causation from this dataset alone. The at-risk threshold (Q5) identifies customers who behaviorally resemble past churners — it does not guarantee they will churn.

- **Time horizon.** CLV is capped at the 48-month observation window. For low-churn segments (Enterprise), this likely underestimates true CLV substantially.

