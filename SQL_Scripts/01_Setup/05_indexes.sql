-- ============================================================
-- FILE: 01_Setup/05_indexes.sql
-- PURPOSE: Speed up all analytical queries
-- ============================================================

USE customer_intelligence_platform;

-- fact_sales indexes (most queried table)
CREATE INDEX idx_sales_customer  ON fact_sales(customer_id);
CREATE INDEX idx_sales_product   ON fact_sales(product_id);
CREATE INDEX idx_sales_date      ON fact_sales(date_id);
CREATE INDEX idx_sales_order     ON fact_sales(order_id);
CREATE INDEX idx_sales_channel   ON fact_sales(channel_id);
CREATE INDEX idx_sales_cust_date ON fact_sales(customer_id, date_id);

-- customer_activity indexes
CREATE INDEX idx_activity_customer ON customer_activity(customer_id);
CREATE INDEX idx_activity_date     ON customer_activity(activity_date);

-- support_tickets indexes
CREATE INDEX idx_ticket_customer ON support_tickets(customer_id);
CREATE INDEX idx_ticket_date     ON support_tickets(ticket_date);

-- dim_customer indexes
CREATE INDEX idx_customer_city    ON dim_customer(city);
CREATE INDEX idx_customer_channel ON dim_customer(acquisition_channel_id);
CREATE INDEX idx_customer_signup  ON dim_customer(signup_date);
CREATE INDEX idx_customer_tier    ON dim_customer(customer_tier);

-- Verify indexes
SHOW INDEX FROM fact_sales;