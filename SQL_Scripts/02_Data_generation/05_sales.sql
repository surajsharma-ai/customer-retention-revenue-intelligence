-- ============================================================
-- FILE: 02_Data_Generation/05_sales.sql
-- PURPOSE: Generate ~10,000 realistic sales transactions
-- THIS IS THE MOST IMPORTANT DATA TABLE
-- ============================================================

USE customer_intelligence_platform;

DELIMITER $$

CREATE PROCEDURE generate_sales_data()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE v_cust_id INT;
    DECLARE v_prod_id INT;
    DECLARE v_order_date DATE;
    DECLARE v_date_id INT;
    DECLARE v_qty INT;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_cost DECIMAL(10,2);
    DECLARE v_discount DECIMAL(5,2);
    DECLARE v_revenue DECIMAL(12,2);
    DECLARE v_profit DECIMAL(12,2);
    DECLARE v_order_id INT DEFAULT 1000;
    DECLARE v_items_per_order INT;
    DECLARE v_channel INT;
    DECLARE v_signup DATE;
    DECLARE j INT;
    
    WHILE i <= 4000 DO
    
        -- Pick a random customer (1 to 500)
        SET v_cust_id = FLOOR(1 + RAND() * 500);
        
        -- Get their signup date and channel
        SELECT signup_date, acquisition_channel_id 
        INTO v_signup, v_channel
        FROM dim_customer 
        WHERE customer_id = v_cust_id;
        
        -- Order date must be AFTER signup date
        SET v_order_date = DATE_ADD(v_signup, 
            INTERVAL FLOOR(RAND() * 
            DATEDIFF('2024-11-30', v_signup)) DAY);
        
        -- Safety check
        IF v_order_date > '2024-11-30' THEN
            SET v_order_date = '2024-11-30';
        END IF;
        
        -- Convert date to date_id format (YYYYMMDD)
        SET v_date_id = YEAR(v_order_date) * 10000 
                       + MONTH(v_order_date) * 100 
                       + DAY(v_order_date);
        
        -- New order number
        SET v_order_id = v_order_id + 1;
        
        -- Each order has 1-4 items
        SET v_items_per_order = FLOOR(1 + RAND() * 4);
        
        -- Loop for each item in the order
        SET j = 1;
        WHILE j <= v_items_per_order DO
        
            -- Pick random product (1 to 50)
            SET v_prod_id = FLOOR(1 + RAND() * 50);
            
            -- Get product prices
            SELECT unit_price, cost_price 
            INTO v_price, v_cost
            FROM dim_product 
            WHERE product_id = v_prod_id;
            
            -- Quantity: 1-3 units
            SET v_qty = FLOOR(1 + RAND() * 3);
            
            -- Discount: 0-15%, higher in festive season
            SET v_discount = ROUND(RAND() * 15, 2);
            IF MONTH(v_order_date) IN (10, 11, 12) THEN
                SET v_discount = ROUND(v_discount + RAND() * 10, 2);
            END IF;
            IF v_discount > 30 THEN SET v_discount = 30; END IF;
            
            -- Calculate revenue and profit
            SET v_revenue = ROUND(
                v_qty * v_price * (1 - v_discount/100), 2
            );
            SET v_profit = ROUND(
                v_revenue - (v_qty * v_cost), 2
            );
            
            -- Insert the sale
            INSERT INTO fact_sales (
                order_id, customer_id, product_id, date_id,
                channel_id, quantity, unit_price, discount_pct,
                revenue, cost, profit
            ) VALUES (
                v_order_id, v_cust_id, v_prod_id, v_date_id,
                v_channel, v_qty, v_price, v_discount,
                v_revenue, v_qty * v_cost, v_profit
            );
            
            SET j = j + 1;
        END WHILE;
        
        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- Execute (THIS TAKES 30-60 SECONDS - BE PATIENT)
CALL generate_sales_data();

-- Total rows
SELECT COUNT(*) AS total_sale_rows FROM fact_sales;
-- Expected: ~10,000

SELECT COUNT(DISTINCT order_id) AS total_orders FROM fact_sales;
-- Expected: ~4,000

SELECT 
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(revenue), 2) AS avg_transaction,
    COUNT(DISTINCT customer_id) AS customers_with_orders
FROM fact_sales;

SELECT 
    YEAR(dd.full_date) AS yr,
    MONTH(dd.full_date) AS mo,
    COUNT(*) AS transactions,
    ROUND(SUM(fs.revenue), 2) AS revenue
FROM fact_sales fs
JOIN dim_date dd ON fs.date_id = dd.date_id
GROUP BY YEAR(dd.full_date), MONTH(dd.full_date)
ORDER BY yr, mo
LIMIT 12;