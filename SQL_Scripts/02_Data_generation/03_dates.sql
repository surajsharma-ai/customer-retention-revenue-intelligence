-- ============================================================
-- FILE: 02_Data_Generation/03_dates.sql
-- PURPOSE: Generate every single day from 2022 to 2024
-- THIS IS A STORED PROCEDURE (reusable code block)
-- ============================================================

USE customer_intelligence_platform;

-- First, create the procedure
DELIMITER $$

CREATE PROCEDURE populate_dim_date(
    IN start_date DATE, 
    IN end_date DATE
)
BEGIN
    DECLARE current_date_val DATE;
    SET current_date_val = start_date;
    
    WHILE current_date_val <= end_date DO
        INSERT INTO dim_date (
            date_id, full_date, day_of_week, day_num,
            week_num, month_num, month_name, quarter_num,
            year_num, is_weekend, fiscal_year, fiscal_quarter
        )
        VALUES (
            -- date_id in YYYYMMDD format (e.g., 20220115)
            YEAR(current_date_val) * 10000 
                + MONTH(current_date_val) * 100 
                + DAY(current_date_val),
            
            current_date_val,
            DAYNAME(current_date_val),
            DAY(current_date_val),
            WEEKOFYEAR(current_date_val),
            MONTH(current_date_val),
            MONTHNAME(current_date_val),
            QUARTER(current_date_val),
            YEAR(current_date_val),
            
            CASE WHEN DAYOFWEEK(current_date_val) IN (1, 7) 
                 THEN TRUE ELSE FALSE END,
            
            -- Fiscal year (April start for Indian companies)
            CASE WHEN MONTH(current_date_val) >= 4 
                 THEN YEAR(current_date_val)
                 ELSE YEAR(current_date_val) - 1 END,
            
            -- Fiscal quarter
            CASE 
                WHEN MONTH(current_date_val) IN (4,5,6)   THEN 1
                WHEN MONTH(current_date_val) IN (7,8,9)   THEN 2
                WHEN MONTH(current_date_val) IN (10,11,12) THEN 3
                ELSE 4 
            END
        );
        
        SET current_date_val = DATE_ADD(current_date_val, INTERVAL 1 DAY);
    END WHILE;
END$$

DELIMITER ;