-- ============================================================
-- FILE: 03_Analytics/03_cohort_retention.sql
-- PURPOSE: Track how long customers stay loyal by cohort
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_cohort_retention AS
WITH customer_cohort AS (
    SELECT 
        customer_id,
        DATE_FORMAT(signup_date, '%Y-%m') AS cohort_month
    FROM dim_customer
),
customer_orders AS (
    SELECT 
        fs.customer_id,
        DATE_FORMAT(dd.full_date, '%Y-%m') AS order_month
    FROM fact_sales fs
    JOIN dim_date dd ON fs.date_id = dd.date_id
    GROUP BY fs.customer_id, DATE_FORMAT(dd.full_date, '%Y-%m')
),
cohort_data AS (
    SELECT 
        cc.cohort_month,
        cc.customer_id,
        TIMESTAMPDIFF(
            MONTH, 
            STR_TO_DATE(CONCAT(cc.cohort_month, '-01'), '%Y-%m-%d'),
            STR_TO_DATE(CONCAT(co.order_month, '-01'), '%Y-%m-%d')
        ) AS month_number
    FROM customer_cohort cc
    JOIN customer_orders co ON cc.customer_id = co.customer_id
),
cohort_size AS (
    SELECT 
        cohort_month,
        COUNT(DISTINCT customer_id) AS total_customers
    FROM customer_cohort
    GROUP BY cohort_month
),
retention_data AS (
    SELECT 
        cd.cohort_month,
        cd.month_number,
        COUNT(DISTINCT cd.customer_id) AS active_customers
    FROM cohort_data cd
    WHERE cd.month_number >= 0 AND cd.month_number <= 12
    GROUP BY cd.cohort_month, cd.month_number
)
SELECT 
    rd.cohort_month,
    cs.total_customers AS cohort_size,
    rd.month_number,
    rd.active_customers,
    ROUND(
        rd.active_customers * 100.0 / cs.total_customers, 1
    ) AS retention_rate
FROM retention_data rd
JOIN cohort_size cs ON rd.cohort_month = cs.cohort_month
ORDER BY rd.cohort_month, rd.month_number;