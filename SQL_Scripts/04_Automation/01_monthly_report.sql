-- ============================================================
-- FILE: 04_Automation/01_monthly_report.sql
-- PURPOSE: One-click monthly business report
-- ============================================================

USE customer_intelligence_platform;

DELIMITER $$

CREATE PROCEDURE generate_monthly_report(
    IN report_year INT,
    IN report_month INT
)
BEGIN
    DECLARE v_start DATE;
    DECLARE v_end DATE;
    
    SET v_start = DATE(CONCAT(report_year, '-', 
                  LPAD(report_month, 2, '0'), '-01'));
    SET v_end = LAST_DAY(v_start);
    
    -- Header
    SELECT CONCAT('═══ MONTHLY REPORT: ', 
                  MONTHNAME(v_start), ' ', report_year, 
                  ' ═══') AS report_title;
    
    -- Revenue Summary
    SELECT 
        ROUND(SUM(fs.revenue), 2) AS month_revenue,
        ROUND(SUM(fs.profit), 2) AS month_profit,
        COUNT(DISTINCT fs.order_id) AS total_orders,
        COUNT(DISTINCT fs.customer_id) AS active_customers,
        ROUND(SUM(fs.revenue) / COUNT(DISTINCT fs.order_id), 2) AS avg_order_value
    FROM fact_sales fs
    JOIN dim_date dd ON fs.date_id = dd.date_id
    WHERE dd.full_date BETWEEN v_start AND v_end;
    
    -- Churn Alert
    SELECT 
        risk_level,
        COUNT(*) AS customer_count,
        ROUND(SUM(revenue_at_risk), 2) AS revenue_at_risk
    FROM vw_churn_risk
    WHERE risk_level IN ('Critical', 'High')
    GROUP BY risk_level;
    
    -- Top 10 Customers
    SELECT 
        fs.customer_id,
        dc.first_name,
        dc.last_name,
        ROUND(SUM(fs.revenue), 2) AS revenue
    FROM fact_sales fs
    JOIN dim_date dd ON fs.date_id = dd.date_id
    JOIN dim_customer dc ON fs.customer_id = dc.customer_id
    WHERE dd.full_date BETWEEN v_start AND v_end
    GROUP BY fs.customer_id, dc.first_name, dc.last_name
    ORDER BY revenue DESC
    LIMIT 10;
    
    -- Segment Distribution
    SELECT 
        customer_segment,
        COUNT(*) AS customers,
        ROUND(SUM(monetary), 2) AS total_revenue
    FROM vw_rfm_segmentation
    GROUP BY customer_segment
    ORDER BY total_revenue DESC;
    
END$$

DELIMITER ;