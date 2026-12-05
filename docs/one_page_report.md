# Blinkit Delivery SLA — Operational Diagnostic Report

## Headline
Overall sub-10-minute delivery compliance is 79.01%, falling short of the 80% target, with significant variation across store-hour combinations.

## Audience and Timeline
**Audience:** Regional Operations Director and Operations Team  
**Review period:** 5 October – 1 November 2026

## Data Source and Period
Analysis covers 6,000 orders across 13 stores over 28 days. Cancelled orders are excluded from delivery compliance calculations.

## Decision Required
Approve targeted operational reviews of low-performing store-hour combinations and the Fruits & Vegetables category before the next quarterly review.

## What We Found
- Overall compliance is **79.01%**, 0.99 percentage points below the 80% target.
- Compliance declined from **80.97%** in the first seven days to **76.14%** in the last seven days.
- **Whitefield–Lunch (42.63%)**, **Andheri–Evening (48.49%)**, and **Koramangala–Evening (59.54%)** are the three weakest cluster-hour cells.
- Fruits & Vegetables has the lowest category compliance at **62.40%**.
- Evening compliance is **69.17%**, compared with **89.92%** during Morning hours.

## Evidence
- `daily_compliance.csv` — daily trend
- `cluster_band_cells.csv` — cluster-hour performance
- `category_compliance.csv` — category performance
- `kpi_summary.csv` — KPI summary
- `01_foundation.sql`,`02_aggregation_joins.sql`, `03_segments.sql`, `04_trend.sql` — SQL analysis

## Recommendation
1. **Investigate** staffing, order volume and dispatch processes at Whitefield during Lunch.
2. **Review** evening operations at Andheri and Koramangala to identify possible bottlenecks.
3. **Audit** picking and packing workflows for Fruits & Vegetables orders.

These are investigation priorities; the cause of underperformance is unknown.

## Next Steps
The Regional Operations Director should assign store-level reviews and request an initial findings update by **15 December 2026**.

## Limitations
Daily figures are noisy, with approximately 200 delivered orders per day. The dataset shows performance patterns but does not establish their causes. Staffing, traffic, weather and inventory conditions are not directly measured. Cancelled orders are excluded, and the compliance boundary is inclusive of 10 minutes (≤10).
