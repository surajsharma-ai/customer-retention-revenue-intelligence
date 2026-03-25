-- ============================================================
-- FILE: 01_Setup/03_fact_table.sql
-- PURPOSE: Central fact table connecting all dimensions
-- RUN AFTER all dimension tables are created
-- ============================================================

USE customer_intelligence_platform;

CREATE TABLE fact_sales (
    sale_id       INT PRIMARY KEY AUTO_INCREMENT,
    order_id      INT NOT NULL,
    customer_id   INT NOT NULL,
    product_id    INT NOT NULL,
    date_id       INT NOT NULL,
    channel_id    INT,
    quantity      INT NOT NULL CHECK (quantity > 0),
    unit_price    DECIMAL(10,2) NOT NULL,
    discount_pct  DECIMAL(5,2) DEFAULT 0.00,
    revenue       DECIMAL(12,2) NOT NULL,
    cost          DECIMAL(12,2) NOT NULL,
    profit        DECIMAL(12,2) NOT NULL,
    
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id)
);