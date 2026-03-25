-- ============================================================
-- FILE: 03_Analytics/01_customer_lifetime_value.sql
-- PURPOSE: Calculate CLV for every customer
-- THIS IS THE MOST VALUABLE BUSINESS METRIC
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_customer_clv AS

-- Step 1: Calculate raw metrics per customer using CTE
WITH customer_metrics AS (
    SELECT 
        fs.customer_id,
        
        -- How many orders did they place?
        COUNT(DISTINCT fs.order_id) AS total_orders,
        
        -- How much did they spend in total?
        SUM(fs.revenue) AS total_revenue,
        
        -- How much profit did they generate?
        SUM(fs.profit) AS total_profit,
        
        -- What is their average order value?
        ROUND(SUM(fs.revenue) / COUNT(DISTINCT fs.order_id), 2) 
            AS avg_order_value,
        
        -- When was their first purchase?
        MIN(dd.full_date) AS first_purchase,
        
        -- When was their most recent purchase?
        MAX(dd.full_date) AS last_purchase,
        
        -- How many months have they been a customer? (minimum 1)
        GREATEST(
            TIMESTAMPDIFF(MONTH, MIN(dd.full_date), MAX(dd.full_date)),
            1
        ) AS lifespan_months,
        
        -- How many days since they last bought something?
        DATEDIFF(CURDATE(), MAX(dd.full_date)) AS days_since_last_purchase,
        
        -- Total items purchased
        SUM(fs.quantity) AS total_items,
        
        -- Average discount they received
        ROUND(AVG(fs.discount_pct), 2) AS avg_discount
        
    FROM fact_sales fs
    JOIN dim_date dd ON fs.date_id = dd.date_id
    GROUP BY fs.customer_id
)

-- Step 2: Calculate CLV and classify customers
SELECT 
    cm.customer_id,
    dc.first_name,
    dc.last_name,
    dc.city,
    dc.customer_tier,
    dc.signup_date,
    
    -- Raw metrics
    cm.total_orders,
    cm.total_revenue,
    cm.total_profit,
    cm.avg_order_value,
    cm.total_items,
    cm.avg_discount,
    cm.first_purchase,
    cm.last_purchase,
    cm.lifespan_months,
    cm.days_since_last_purchase,
    
    -- Purchase frequency (orders per month)
    ROUND(cm.total_orders / cm.lifespan_months, 2) 
        AS purchase_frequency,
    
    -- ═══════════════════════════════════
    -- THE CLV FORMULA
    -- CLV = AOV × Frequency × Lifespan
    -- ═══════════════════════════════════
    ROUND(
        (cm.total_revenue / cm.total_orders)     -- AOV
        * (cm.total_orders / cm.lifespan_months)  -- Frequency
        * cm.lifespan_months,                     -- Lifespan
        2
    ) AS customer_lifetime_value,
    
    -- Projected annual revenue if pattern continues
    ROUND(
        (cm.total_revenue / cm.lifespan_months) * 12,
        2
    ) AS projected_annual_clv,
    
    -- CLV based on profit (not just revenue)
    ROUND(
        (cm.total_profit / cm.total_orders)
        * (cm.total_orders / cm.lifespan_months)
        * cm.lifespan_months,
        2
    ) AS profit_based_clv,
    
    -- CLV Tier classification
    CASE 
        WHEN cm.total_revenue >= 50000 THEN 'Diamond'
        WHEN cm.total_revenue >= 25000 THEN 'Platinum'
        WHEN cm.total_revenue >= 10000 THEN 'Gold'
        WHEN cm.total_revenue >= 5000  THEN 'Silver'
        ELSE 'Bronze'
    END AS clv_tier

FROM customer_metrics cm
JOIN dim_customer dc ON cm.customer_id = dc.customer_id
ORDER BY customer_lifetime_value DESC;