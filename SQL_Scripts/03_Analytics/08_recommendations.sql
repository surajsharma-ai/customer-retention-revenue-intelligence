-- ============================================================
-- FILE: 03_Analytics/08_recommendations.sql
-- PURPOSE: Auto-generate action plans per customer
-- ============================================================

USE customer_intelligence_platform;

CREATE VIEW vw_recommendations AS
SELECT 
    rfm.customer_id,
    rfm.first_name,
    rfm.last_name,
    rfm.customer_segment,
    rfm.monetary AS total_spend,
    rfm.recency_days,
    rfm.frequency AS order_count,
    cr.risk_level,
    cr.churn_risk_score,
    cr.revenue_at_risk,
    
    CASE rfm.customer_segment
        WHEN 'Champions' THEN 
            'VIP Rewards: Early access, exclusive discounts, personal manager'
        WHEN 'Loyal Customers' THEN 
            'Loyalty Program: Referral bonuses, tier upgrades, birthday rewards'
        WHEN 'Potential Loyalists' THEN 
            'Engagement: Product recommendations, loyalty onboarding'
        WHEN 'Recent Customers' THEN 
            'Welcome Journey: Onboarding emails, 2nd purchase incentive'
        WHEN 'Promising' THEN 
            'Nurture: Educational content, product tips'
        WHEN 'Need Attention' THEN 
            'Re-engage: Limited time offer, feedback survey'
        WHEN 'About to Sleep' THEN 
            'Win-back: 15% discount, "We miss you" email, free shipping'
        WHEN 'At Risk' THEN 
            'Urgent Retention: 20% coupon, personal call, priority support'
        WHEN 'Cannot Lose Them' THEN 
            'Critical Save: Executive outreach, custom deal, dedicated support'
        WHEN 'Hibernating' THEN 
            'Reactivation: Flash sale, new product showcase'
        WHEN 'Lost' THEN 
            'Last Attempt: 25% discount, new value proposition'
        ELSE 'Standard marketing communications'
    END AS recommended_action,
    
    CASE rfm.customer_segment
        WHEN 'Cannot Lose Them' THEN 1
        WHEN 'Champions' THEN 2
        WHEN 'At Risk' THEN 3
        WHEN 'Loyal Customers' THEN 4
        WHEN 'Need Attention' THEN 5
        WHEN 'About to Sleep' THEN 6
        WHEN 'Potential Loyalists' THEN 7
        WHEN 'Recent Customers' THEN 8
        WHEN 'Promising' THEN 9
        WHEN 'Hibernating' THEN 10
        WHEN 'Lost' THEN 11
        ELSE 12
    END AS action_priority,
    
    CASE rfm.customer_segment
        WHEN 'Cannot Lose Them' THEN 'Phone Call + Personal Email'
        WHEN 'Champions' THEN 'Personal Email + App Notification'
        WHEN 'At Risk' THEN 'Email + SMS + Phone'
        WHEN 'Loyal Customers' THEN 'Email + App Notification'
        ELSE 'Email'
    END AS communication_channel

FROM vw_rfm_segmentation rfm
LEFT JOIN vw_churn_risk cr ON rfm.customer_id = cr.customer_id
ORDER BY action_priority, cr.revenue_at_risk DESC;