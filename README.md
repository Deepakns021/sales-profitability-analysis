# Sales & Profitability Dashboard

## Business question

Where are retail sales and profitability strongest, and which discount, geographic, and product segments need commercial action?

## Executive summary

- **$2,296,196 sales** generated **$286,241 profit**, a **12.5% profit margin**.
- The **West** leads regional profit; the **Central** region has the weakest margin.
- Discount bands above 20% are aggregate loss-making.
- **Tables** and **Bookcases** are the only sub-categories with negative aggregate profit.

## What is included

- `dashboard.html` — self-contained interactive dashboard
- `sales_profitability_analysis.ipynb` — reproducible analysis notebook
- `analysis_queries.sql` — portable SQL template
- `artifact.json` — dashboard source specification

## Data quality and scope

- Source: Sample Superstore CSV ([Kaggle source](https://www.kaggle.com/datasets/bravehart101/sample-supermarket-dataset)); a CC0 copy is included in `data/` for reproducibility.
- Grain: retail transaction line. **Do not interpret row counts as unique orders or customers.**
- Rows: 9,994 raw, 9,977 after removing 17 exact duplicates (0.17%).
- Missing values: none across the 13 supplied fields.
- No order date, order ID, customer ID, or customer name is present. The dashboard therefore excludes time series, order counts, and customer-level KPIs.

## Recommendations

1. Set a review threshold or margin floor for discounts above 20%.
2. Audit price, cost, and discount policy for Tables and Bookcases before pursuing more volume.
3. Direct growth investment toward Technology and Office Supplies, where margin and profit contribution are strongest.

## Tools

Python, pandas, Jupyter, SQL, and a portable HTML dashboard artifact.
