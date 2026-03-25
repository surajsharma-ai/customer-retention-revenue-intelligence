-- FILE: 04_Automation/02_tier_update.sql


USE customer_intelligence_platform;

DROP PROCEDURE IF EXISTS update_customer_tiers;

DELIMITER $$

CREATE PROCEDURE update_customer_tiers()
BEGIN

    UPDATE dim_customer dc
    JOIN (
        SELECT 
            customer_id,
            CASE 
                WHEN SUM(revenue) >= 50000 THEN 'Platinum'
                WHEN SUM(revenue) >= 25000 THEN 'Gold'
                WHEN SUM(revenue) >= 10000 THEN 'Silver'
                ELSE 'Bronze'
            END AS new_tier
        FROM fact_sales
        GROUP BY customer_id
    ) calc 
    ON dc.customer_id = calc.customer_id

    SET dc.customer_tier = calc.new_tier
    WHERE dc.customer_tier <> calc.new_tier;

    SELECT ROW_COUNT() AS tiers_updated;

    SELECT 
        customer_tier,
        COUNT(*) AS count
    FROM dim_customer
    GROUP BY customer_tier
    ORDER BY FIELD(customer_tier,'Platinum','Gold','Silver','Bronze');

END $$

DELIMITER ;
SET SQL_SAFE_UPDATES = 0;

CALL update_customer_tiers();