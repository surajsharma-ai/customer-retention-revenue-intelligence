-- ============================================================
-- FILE: 03_Analytics/07_monthly_trends.sql
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_monthly_trends AS
SELECT 
    dd.year_num,
    dd.month_num,
    dd.month_name,
    CONCAT(dd.year_num,'-',LPAD(dd.month_num,2,'0')) AS `year_month`,
    
    ROUND(SUM(fs.revenue), 2) AS monthly_revenue,
    ROUND(SUM(fs.profit), 2) AS monthly_profit,
    
    COUNT(DISTINCT fs.order_id) AS total_orders,
    ROUND(SUM(fs.revenue) / NULLIF(COUNT(DISTINCT fs.order_id), 0), 2) 
        AS avg_order_value,
    
    COUNT(DISTINCT fs.customer_id) AS active_customers,
    SUM(fs.quantity) AS items_sold,
    ROUND(AVG(fs.discount_pct), 1) AS avg_discount_pct,
    
    -- Month over month revenue growth
    ROUND(
        (SUM(fs.revenue) - LAG(SUM(fs.revenue)) OVER (
            ORDER BY dd.year_num, dd.month_num))
        / NULLIF(LAG(SUM(fs.revenue)) OVER (
            ORDER BY dd.year_num, dd.month_num), 0)
        * 100, 1
    ) AS revenue_growth_pct
    
FROM fact_sales fs
JOIN dim_date dd ON fs.date_id = dd.date_id
GROUP BY dd.year_num, dd.month_num, dd.month_name
ORDER BY dd.year_num, dd.month_num;



SELECT `year_month`, monthly_revenue, total_orders, 
       revenue_growth_pct 
FROM vw_monthly_trends
ORDER BY `year_month`;