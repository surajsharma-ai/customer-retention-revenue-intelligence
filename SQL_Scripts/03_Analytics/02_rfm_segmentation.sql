-- ============================================================
-- FILE: 03_Analytics/02_rfm_segmentation.sql
-- PURPOSE: Classify every customer into business segments
-- MOST IMPRESSIVE ANALYTICS PIECE FOR INTERVIEWS
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_rfm_segmentation AS

-- Step 1: Calculate raw RFM values
WITH rfm_base AS (
    SELECT 
        fs.customer_id,
        -- R = Days since last purchase (lower = better)
        DATEDIFF(CURDATE(), MAX(dd.full_date)) AS recency_days,
        -- F = Total number of orders (higher = better)
        COUNT(DISTINCT fs.order_id) AS frequency,
        -- M = Total money spent (higher = better)
        ROUND(SUM(fs.revenue), 2) AS monetary
    FROM fact_sales fs
    JOIN dim_date dd ON fs.date_id = dd.date_id
    GROUP BY fs.customer_id
),

-- Step 2: Score each metric 1-5
rfm_scored AS (
    SELECT 
        customer_id,
        recency_days,
        frequency,
        monetary,
        
        -- NTILE(5) divides customers into 5 equal groups
        -- For Recency: ORDER BY DESC because FEWER days = BETTER
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
        
        -- For Frequency: ORDER BY ASC because MORE orders = BETTER
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        
        -- For Monetary: ORDER BY ASC because MORE spending = BETTER
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
        
    FROM rfm_base
)

-- Step 3: Assign business segments
SELECT 
    rs.customer_id,
    dc.first_name,
    dc.last_name,
    dc.city,
    dc.customer_tier,
    
    rs.recency_days,
    rs.frequency,
    rs.monetary,
    rs.r_score,
    rs.f_score,
    rs.m_score,
    
    -- RFM code like "555" or "312"
    CONCAT(rs.r_score, rs.f_score, rs.m_score) AS rfm_code,
    (rs.r_score + rs.f_score + rs.m_score) AS rfm_total,
    
    -- Business segment based on score patterns
    CASE 
        WHEN rs.r_score >= 4 AND rs.f_score >= 4 AND rs.m_score >= 4 
            THEN 'Champions'
        WHEN rs.f_score >= 4 AND rs.m_score >= 3 
            THEN 'Loyal Customers'
        WHEN rs.r_score >= 4 AND rs.f_score >= 2 AND rs.f_score <= 4 
            THEN 'Potential Loyalists'
        WHEN rs.r_score >= 4 AND rs.f_score <= 2 
            THEN 'Recent Customers'
        WHEN rs.r_score >= 3 AND rs.f_score <= 2 
            THEN 'Promising'
        WHEN rs.r_score >= 3 AND rs.f_score >= 3 AND rs.m_score >= 3 
            THEN 'Need Attention'
        WHEN rs.r_score >= 2 AND rs.r_score <= 3 AND rs.f_score <= 3 
            THEN 'About to Sleep'
        WHEN rs.r_score <= 2 AND rs.f_score >= 3 AND rs.m_score >= 3 
            THEN 'At Risk'
        WHEN rs.r_score <= 2 AND rs.f_score >= 4 AND rs.m_score >= 4 
            THEN 'Cannot Lose Them'
        WHEN rs.r_score <= 2 AND rs.f_score <= 2 
            THEN 'Hibernating'
        WHEN rs.r_score = 1 AND rs.f_score <= 2 AND rs.m_score <= 2 
            THEN 'Lost'
        ELSE 'Other'
    END AS customer_segment

FROM rfm_scored rs
JOIN dim_customer dc ON rs.customer_id = dc.customer_id
ORDER BY rfm_total DESC;