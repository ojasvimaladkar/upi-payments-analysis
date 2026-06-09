-- UPI Payments Analysis
-- Data: NPCI monthly aggregate data 2016-2025
-- Author: [your name]

-- ============================================
-- 1. YEARLY AGGREGATION
-- ============================================
SELECT 
    year,
    SUM(volume_mn) as total_volume_mn,
    SUM(value_cr) as total_value_cr
FROM upi_transactions
GROUP BY year
ORDER BY year;


-- ============================================
-- 2. YEAR-ON-YEAR GROWTH
-- ============================================
WITH yearly AS (
    SELECT 
        year,
        SUM(volume_mn) as total_volume_mn,
        SUM(value_cr) as total_value_cr
    FROM upi_transactions
    GROUP BY year
),
yoy_growth AS (
    SELECT
        year,
        total_volume_mn,
        total_value_cr,
        LAG(total_volume_mn) OVER (ORDER BY year) as prev_volume,
        ROUND((total_volume_mn - LAG(total_volume_mn) OVER (ORDER BY year)) 
              / LAG(total_volume_mn) OVER (ORDER BY year) * 100, 2) as yoy_growth_pct
    FROM yearly
)
SELECT * FROM yoy_growth;


-- ============================================
-- 3. ROLLING 3-MONTH AVERAGE
-- ============================================
SELECT
    month,
    year,
    volume_mn,
    ROUND(AVG(volume_mn) OVER (
        ORDER BY month 
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) as rolling_3m_avg
FROM upi_transactions
WHERE volume_mn IS NOT NULL
ORDER BY month;


-- ============================================
-- 4. ERA-WISE AGGREGATION
-- ============================================
SELECT
    era,
    COUNT(*) as months,
    ROUND(SUM(volume_mn), 2) as total_volume_mn,
    ROUND(SUM(value_cr), 2) as total_value_cr,
    ROUND(AVG(volume_mn), 2) as avg_monthly_volume,
    ROUND(AVG(avg_txn_value), 2) as avg_txn_value
FROM upi_transactions
WHERE volume_mn IS NOT NULL
GROUP BY era
ORDER BY MIN(month);


-- ============================================
-- 5. TOP 10 MONTHS BY VOLUME
-- ============================================
SELECT
    month,
    year,
    era,
    volume_mn,
    value_cr,
    DENSE_RANK() OVER (ORDER BY volume_mn DESC) as volume_rank
FROM upi_transactions
WHERE volume_mn IS NOT NULL
LIMIT 10;


-- ============================================
-- 6. MONTH-ON-MONTH CHANGE
-- ============================================
SELECT
    month,
    year,
    era,
    volume_mn,
    LAG(volume_mn) OVER (ORDER BY month) as prev_month_volume,
    ROUND(volume_mn - LAG(volume_mn) OVER (ORDER BY month), 2) as abs_change,
    ROUND((volume_mn - LAG(volume_mn) OVER (ORDER BY month)) 
          / LAG(volume_mn) OVER (ORDER BY month) * 100, 2) as mom_pct_change
FROM upi_transactions
WHERE volume_mn IS NOT NULL
ORDER BY month;


-- ============================================
-- 7. CUMULATIVE VOLUME OVER TIME
-- ============================================
SELECT
    month,
    year,
    era,
    volume_mn,
    ROUND(SUM(volume_mn) OVER (ORDER BY month), 2) as cumulative_volume
FROM upi_transactions
WHERE volume_mn IS NOT NULL
ORDER BY month;


-- ============================================
-- 8. BANK ADOPTION VS VOLUME
-- ============================================
SELECT
    year,
    ROUND(AVG(banks_live), 0) as avg_banks,
    ROUND(SUM(volume_mn), 2) as total_volume,
    ROUND(SUM(volume_mn) / AVG(banks_live), 2) as volume_per_bank
FROM upi_transactions
WHERE volume_mn IS NOT NULL
GROUP BY year
ORDER BY year;


-- ============================================
-- 9. QUARTERLY RANKING
-- ============================================
WITH quarterly AS (
    SELECT
        year,
        quarter,
        ROUND(SUM(volume_mn), 2) as total_volume,
        ROUND(SUM(value_cr), 2) as total_value,
        ROUND(AVG(avg_txn_value), 2) as avg_txn_value
    FROM upi_transactions
    WHERE volume_mn IS NOT NULL
    GROUP BY year, quarter
)
SELECT
    *,
    RANK() OVER (PARTITION BY year ORDER BY total_volume DESC) as rank_in_year
FROM quarterly
ORDER BY year, quarter;


-- ============================================
-- 10. COVID ANOMALY DETECTION
-- ============================================
SELECT
    month,
    volume_mn,
    value_cr,
    avg_txn_value,
    era,
    CASE 
        WHEN month BETWEEN '2020-03-01' AND '2020-06-01' THEN 'Lockdown'
        WHEN month BETWEEN '2020-07-01' AND '2020-12-01' THEN 'Recovery'
        WHEN month BETWEEN '2021-01-01' AND '2021-06-01' THEN 'Second wave'
        ELSE era
    END as covid_phase
FROM upi_transactions
WHERE year BETWEEN 2019 AND 2022
ORDER BY month;