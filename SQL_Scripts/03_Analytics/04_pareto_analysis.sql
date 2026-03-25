-- ============================================================
-- FILE: 03_Analytics/04_pareto_analysis.sql
-- PURPOSE: Find which 20% customers generate 80% revenue
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_pareto_analysis AS
WITH customer_revenue AS (
    SELECT 
        fs.customer_id,
        dc.first_name,
        dc.last_name,
        dc.city,
        dc.customer_tier,
        SUM(fs.revenue) AS total_revenue,
        SUM(fs.profit) AS total_profit,
        COUNT(DISTINCT fs.order_id) AS total_orders
    FROM fact_sales fs
    JOIN dim_customer dc ON fs.customer_id = dc.customer_id
    GROUP BY fs.customer_id, dc.first_name, dc.last_name, 
             dc.city, dc.customer_tier
),
ranked AS (
    SELECT 
        *,
        ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS revenue_rank,
        COUNT(*) OVER() AS total_customers,
        SUM(total_revenue) OVER() AS company_total_revenue,
        SUM(total_revenue) OVER (
            ORDER BY total_revenue DESC 
            ROWS UNBOUNDED PRECEDING
        ) AS cumulative_revenue
    FROM customer_revenue
)
SELECT 
    customer_id, first_name, last_name, city, customer_tier,
    total_revenue, total_profit, total_orders, revenue_rank,
    
    ROUND(revenue_rank * 100.0 / total_customers, 1) 
        AS customer_percentile,
    
    ROUND(cumulative_revenue * 100.0 / company_total_revenue, 1) 
        AS cumulative_revenue_pct,
    
    CASE 
        WHEN ROUND(revenue_rank * 100.0 / total_customers, 1) <= 10 
            THEN 'Top 10%'
        WHEN ROUND(revenue_rank * 100.0 / total_customers, 1) <= 20 
            THEN 'Top 20%'
        WHEN ROUND(revenue_rank * 100.0 / total_customers, 1) <= 50 
            THEN 'Top 50%'
        ELSE 'Bottom 50%'
    END AS pareto_group
    
FROM ranked
ORDER BY revenue_rank;