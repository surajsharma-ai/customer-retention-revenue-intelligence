-- ============================================================
-- FILE: 03_Analytics/06_channel_performance.sql
-- PURPOSE: Analyze which marketing channels bring best customers
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_channel_performance AS
SELECT 
    ch.channel_id,
    ch.channel_name,
    ch.channel_type,
    ch.cost_per_acquisition,
    
    COUNT(DISTINCT dc.customer_id) AS total_customers,
    ROUND(SUM(fs.revenue), 2) AS total_revenue,
    ROUND(SUM(fs.profit), 2) AS total_profit,
    
    ROUND(SUM(fs.revenue) / NULLIF(COUNT(DISTINCT dc.customer_id), 0), 2) 
        AS revenue_per_customer,
    
    COUNT(DISTINCT fs.order_id) AS total_orders,
    
    ROUND(
        COUNT(DISTINCT fs.order_id) * 1.0 / 
        NULLIF(COUNT(DISTINCT dc.customer_id), 0), 2
    ) AS orders_per_customer,
    
    ROUND(
        COUNT(DISTINCT dc.customer_id) * ch.cost_per_acquisition, 2
    ) AS total_acquisition_cost,
    
    ROUND(
        (SUM(fs.profit) - COUNT(DISTINCT dc.customer_id) * ch.cost_per_acquisition)
        / NULLIF(COUNT(DISTINCT dc.customer_id) * ch.cost_per_acquisition, 0) 
        * 100, 1
    ) AS roi_pct,
    
    ROUND(
        SUM(CASE WHEN dc.customer_tier IN ('Gold', 'Platinum') 
            THEN 1 ELSE 0 END) * 100.0 / 
        NULLIF(COUNT(DISTINCT dc.customer_id), 0), 1
    ) AS premium_customer_pct,
    
    ROUND(
        SUM(CASE WHEN dc.is_active = TRUE THEN 1 ELSE 0 END) * 100.0 
        / NULLIF(COUNT(DISTINCT dc.customer_id), 0), 1
    ) AS active_customer_pct

FROM dim_channel ch
LEFT JOIN dim_customer dc ON ch.channel_id = dc.acquisition_channel_id
LEFT JOIN fact_sales fs ON dc.customer_id = fs.customer_id
GROUP BY ch.channel_id, ch.channel_name, ch.channel_type, 
         ch.cost_per_acquisition
ORDER BY total_revenue DESC;