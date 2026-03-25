-- ============================================================
-- FILE: 02_Data_Generation/04_customers.sql
-- PURPOSE: Generate 500 realistic Indian customers
-- Uses stored procedure with randomization
-- ============================================================

USE customer_intelligence_platform;

DELIMITER $$

CREATE PROCEDURE generate_customers()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_first VARCHAR(50);
    DECLARE v_last VARCHAR(50);
    DECLARE v_city VARCHAR(50);
    DECLARE v_state VARCHAR(50);
    DECLARE v_age INT;
    DECLARE v_gender ENUM('Male', 'Female', 'Other');
    DECLARE v_channel INT;
    DECLARE v_signup DATE;
    DECLARE v_tier ENUM('Bronze', 'Silver', 'Gold', 'Platinum');
    DECLARE v_active BOOLEAN;
    
    WHILE i <= 500 DO
    
        -- Pick random first name from pool of 30
        SET v_first = ELT(
            FLOOR(1 + RAND() * 30),
            'Aarav','Vivaan','Aditya','Vihaan','Arjun',
            'Sai','Reyansh','Ayaan','Krishna','Ishaan',
            'Ananya','Diya','Myra','Sara','Aanya',
            'Isha','Kavya','Riya','Priya','Neha',
            'Rohan','Karan','Amit','Rahul','Vikram',
            'Sneha','Pooja','Meera','Tanvi','Nisha'
        );
        
        -- Pick random last name from pool of 20
        SET v_last = ELT(
            FLOOR(1 + RAND() * 20),
            'Sharma','Patel','Singh','Kumar','Gupta',
            'Reddy','Nair','Joshi','Mehta','Iyer',
            'Verma','Chopra','Malhotra','Bhatia','Desai',
            'Rao','Pillai','Shah','Agarwal','Mishra'
        );
        
        -- Pick random city
        SET v_city = ELT(
            FLOOR(1 + RAND() * 15),
            'Mumbai','Delhi','Bangalore','Hyderabad','Chennai',
            'Pune','Kolkata','Ahmedabad','Jaipur','Lucknow',
            'Chandigarh','Kochi','Indore','Nagpur','Coimbatore'
        );
        
        -- Map city to state
        SET v_state = CASE v_city
            WHEN 'Mumbai'     THEN 'Maharashtra'
            WHEN 'Delhi'      THEN 'Delhi'
            WHEN 'Bangalore'  THEN 'Karnataka'
            WHEN 'Hyderabad'  THEN 'Telangana'
            WHEN 'Chennai'    THEN 'Tamil Nadu'
            WHEN 'Pune'       THEN 'Maharashtra'
            WHEN 'Kolkata'    THEN 'West Bengal'
            WHEN 'Ahmedabad'  THEN 'Gujarat'
            WHEN 'Jaipur'     THEN 'Rajasthan'
            WHEN 'Lucknow'    THEN 'Uttar Pradesh'
            WHEN 'Chandigarh' THEN 'Punjab'
            WHEN 'Kochi'      THEN 'Kerala'
            WHEN 'Indore'     THEN 'Madhya Pradesh'
            WHEN 'Nagpur'     THEN 'Maharashtra'
            WHEN 'Coimbatore' THEN 'Tamil Nadu'
        END;
        
        -- Age between 22 and 57 (realistic shopping age)
        SET v_age = FLOOR(22 + RAND() * 35);
        
        -- Gender
        SET v_gender = ELT(FLOOR(1 + RAND() * 3), 
                           'Male', 'Female', 'Other');
        
        -- Channel (weighted - Google Ads most common)
        SET v_channel = ELT(
            FLOOR(1 + RAND() * 20),
            1,1,1,1,1,       -- Google Ads = 25%
            2,2,2,            -- Facebook = 15%
            3,3,3,            -- Instagram = 15%
            4,4,              -- YouTube = 10%
            5,5,5,            -- SEO = 15%
            7,                -- Email = 5%
            8,8,              -- Referral = 10%
            10                -- Direct = 5%
        );
        
        -- Signup date spread across 2022-2024
        SET v_signup = DATE_ADD('2022-01-01', 
                       INTERVAL FLOOR(RAND() * 1000) DAY);
        IF v_signup > '2024-10-31' THEN 
            SET v_signup = DATE_SUB(v_signup, INTERVAL 200 DAY); 
        END IF;
        
        -- Tier distribution (40% Bronze, 30% Silver, 20% Gold, 10% Platinum)
        SET v_tier = ELT(
            FLOOR(1 + RAND() * 10),
            'Bronze','Bronze','Bronze','Bronze',
            'Silver','Silver','Silver',
            'Gold','Gold',
            'Platinum'
        );
        
        -- 85% active, 15% churned
        SET v_active = IF(RAND() < 0.85, TRUE, FALSE);
        
        -- Insert the customer
        INSERT INTO dim_customer (
            first_name, last_name, email, phone,
            city, state, age, gender,
            signup_date, acquisition_channel_id,
            customer_tier, is_active
        ) VALUES (
            v_first,
            v_last,
            LOWER(CONCAT(v_first, '.', v_last, i, '@email.com')),
            CONCAT('98', LPAD(FLOOR(RAND() * 100000000), 8, '0')),
            v_city,
            v_state,
            v_age,
            v_gender,
            v_signup,
            v_channel,
            v_tier,
            v_active
        );
        
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- Execute the procedure
CALL generate_customers();