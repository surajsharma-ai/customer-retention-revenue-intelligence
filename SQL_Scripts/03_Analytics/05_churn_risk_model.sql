-- ============================================================
-- FILE: 03_Analytics/05_churn_risk_model.sql
-- PURPOSE: Score every customer's churn risk (0-14 scale)
-- THIS SHOWS PREDICTIVE ANALYTICS THINKING
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_churn_risk AS
WITH purchase_data AS (
    SELECT 
        dc.customer_id,
        MAX(dd.full_date) AS last_purchase_date,
        DATEDIFF(CURDATE(), MAX(dd.full_date)) AS days_since_purchase,
        COUNT(DISTINCT fs.order_id) AS total_orders,
        SUM(fs.revenue) AS total_revenue,
        COUNT(DISTINCT CASE 
            WHEN dd.full_date >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
            THEN fs.order_id END) AS orders_last_3m,
        COUNT(DISTINCT CASE 
            WHEN dd.full_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
            AND dd.full_date < DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
            THEN fs.order_id END) AS orders_prev_3m
    FROM dim_customer dc
    LEFT JOIN fact_sales fs ON dc.customer_id = fs.customer_id
    LEFT JOIN dim_date dd ON fs.date_id = dd.date_id
    GROUP BY dc.customer_id
),
activity_data AS (
    SELECT 
        customer_id,
        COALESCE(SUM(sessions), 0) AS recent_sessions,
        COALESCE(SUM(pages_viewed), 0) AS recent_pages,
        SUM(CASE WHEN cart_abandoned = TRUE THEN 1 ELSE 0 END) 
            AS cart_abandons
    FROM customer_activity
    WHERE activity_date >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
    GROUP BY customer_id
),
support_data AS (
    SELECT 
        customer_id,
        COUNT(*) AS total_tickets,
        COALESCE(AVG(satisfaction_score), 3) AS avg_satisfaction,
        SUM(CASE 
            WHEN priority IN ('High', 'Critical') 
            AND status NOT IN ('Resolved', 'Closed') 
            THEN 1 ELSE 0 
        END) AS unresolved_critical
    FROM support_tickets
    GROUP BY customer_id
),
risk_calc AS (
    SELECT 
        dc.customer_id,
        dc.first_name,
        dc.last_name,
        dc.city,
        dc.customer_tier,
        dc.signup_date,
        dc.is_active,
        
        COALESCE(pd.days_since_purchase, 999) AS days_since_purchase,
        COALESCE(pd.total_orders, 0) AS total_orders,
        COALESCE(pd.total_revenue, 0) AS total_revenue,
        COALESCE(pd.orders_last_3m, 0) AS orders_last_3m,
        COALESCE(pd.orders_prev_3m, 0) AS orders_prev_3m,
        COALESCE(ad.recent_sessions, 0) AS recent_sessions,
        COALESCE(ad.cart_abandons, 0) AS cart_abandons,
        COALESCE(sd.total_tickets, 0) AS total_tickets,
        COALESCE(sd.avg_satisfaction, 3) AS avg_satisfaction,
        COALESCE(sd.unresolved_critical, 0) AS unresolved_critical,
        
        -- RISK SCORE CALCULATION
        -- Factor 1: Purchase recency
        (CASE 
            WHEN COALESCE(pd.days_since_purchase, 999) > 90 THEN 5
            WHEN COALESCE(pd.days_since_purchase, 999) > 60 THEN 3
            WHEN COALESCE(pd.days_since_purchase, 999) > 30 THEN 1
            ELSE 0 END)
        -- Factor 2: Website activity
        + (CASE 
            WHEN COALESCE(ad.recent_sessions, 0) = 0 THEN 2
            WHEN COALESCE(ad.recent_sessions, 0) < 3 THEN 1
            ELSE 0 END)
        -- Factor 3: Satisfaction
        + (CASE 
            WHEN COALESCE(sd.avg_satisfaction, 3) < 2 THEN 3
            WHEN COALESCE(sd.avg_satisfaction, 3) < 3 THEN 2
            ELSE 0 END)
        -- Factor 4: Unresolved issues
        + (CASE 
            WHEN COALESCE(sd.unresolved_critical, 0) > 0 THEN 2
            ELSE 0 END)
        -- Factor 5: High ticket volume
        + (CASE 
            WHEN COALESCE(sd.total_tickets, 0) >= 3 THEN 1
            ELSE 0 END)
        -- Factor 6: Declining frequency
        + (CASE 
            WHEN COALESCE(pd.orders_prev_3m, 0) > 0 
            AND COALESCE(pd.orders_last_3m, 0) = 0 THEN 2
            WHEN COALESCE(pd.orders_prev_3m, 0) > 
                 COALESCE(pd.orders_last_3m, 0) THEN 1
            ELSE 0 END)
        -- Factor 7: Cart abandonment
        + (CASE 
            WHEN COALESCE(ad.cart_abandons, 0) >= 2 THEN 1
            ELSE 0 END)
        AS churn_risk_score
        
    FROM dim_customer dc
    LEFT JOIN purchase_data pd ON dc.customer_id = pd.customer_id
    LEFT JOIN activity_data ad ON dc.customer_id = ad.customer_id
    LEFT JOIN support_data sd ON dc.customer_id = sd.customer_id
)
SELECT 
    *,
    CASE 
        WHEN churn_risk_score >= 10 THEN 'Critical'
        WHEN churn_risk_score >= 7  THEN 'High'
        WHEN churn_risk_score >= 4  THEN 'Medium'
        ELSE 'Low'
    END AS risk_level,
    
    ROUND(
        total_revenue * 
        CASE 
            WHEN churn_risk_score >= 10 THEN 0.90
            WHEN churn_risk_score >= 7  THEN 0.65
            WHEN churn_risk_score >= 4  THEN 0.35
            ELSE 0.10
        END, 2
    ) AS revenue_at_risk,
    
    CASE 
        WHEN COALESCE(days_since_purchase, 999) > 90 THEN 'Long inactivity'
        WHEN avg_satisfaction < 2 THEN 'Very unsatisfied'
        WHEN unresolved_critical > 0 THEN 'Unresolved critical issue'
        WHEN orders_prev_3m > 0 AND orders_last_3m = 0 THEN 'Stopped purchasing'
        WHEN recent_sessions = 0 THEN 'No website engagement'
        WHEN cart_abandons >= 2 THEN 'Repeated cart abandonment'
        ELSE 'Multiple minor factors'
    END AS primary_risk_reason
    
FROM risk_calc;