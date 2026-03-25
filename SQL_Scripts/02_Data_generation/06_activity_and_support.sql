-- ============================================================
-- FILE: 02_Data_Generation/06_activity_and_support.sql
-- PURPOSE: Website activity + support tickets
-- ============================================================

USE customer_intelligence_platform;

-- ═══════════════════════════════════
-- CUSTOMER ACTIVITY DATA (8000 rows)
-- ═══════════════════════════════════

DELIMITER $$

CREATE PROCEDURE generate_activity_data()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_cust_id INT;
    DECLARE v_date DATE;
    DECLARE v_sessions INT;
    DECLARE v_pages INT;
    DECLARE v_time DECIMAL(6,2);
    DECLARE v_cart INT;
    DECLARE v_abandoned BOOLEAN;
    
    WHILE i <= 8000 DO
        SET v_cust_id = FLOOR(1 + RAND() * 500);
        SET v_date = DATE_ADD('2024-01-01', 
                    INTERVAL FLOOR(RAND() * 335) DAY);
        
        SET v_sessions = FLOOR(1 + RAND() * 8 + RAND() * 7);
        SET v_pages = v_sessions * FLOOR(2 + RAND() * 4);
        SET v_time = ROUND(v_sessions * (2 + RAND() * 8), 2);
        SET v_cart = FLOOR(RAND() * 6);
        SET v_abandoned = IF(v_cart > 0 AND RAND() < 0.30, 
                            TRUE, FALSE);
        
        INSERT INTO customer_activity (
            customer_id, activity_date, last_login,
            sessions, pages_viewed, time_spent_min,
            items_in_cart, cart_abandoned
        ) VALUES (
            v_cust_id,
            v_date,
            TIMESTAMP(v_date, SEC_TO_TIME(FLOOR(RAND() * 86400))),
            v_sessions,
            v_pages,
            v_time,
            v_cart,
            v_abandoned
        );
        
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

CALL generate_activity_data();