-- Sales & Profitability Dashboard | reusable SQL template
-- Replace retail_transaction_lines with the table created from SampleSuperstore.csv.
WITH deduplicated AS (
  SELECT DISTINCT *
  FROM retail_transaction_lines
),
base AS (
  SELECT
    *,
    CASE
      WHEN discount = 0 THEN '0%'
      WHEN discount <= 0.20 THEN '1-20%'
      WHEN discount <= 0.40 THEN '21-40%'
      ELSE '41%+'
    END AS discount_band
  FROM deduplicated
)
SELECT
  region,
  SUM(sales) AS sales,
  SUM(profit) AS profit,
  SUM(profit) / NULLIF(SUM(sales), 0) AS profit_margin
FROM base
GROUP BY region
ORDER BY profit DESC;

-- Repeat the same base CTE and group by category, sub_category, or discount_band.
