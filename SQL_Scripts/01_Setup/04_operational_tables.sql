-- ============================================================
-- FILE: 01_Setup/04_operational_tables.sql
-- PURPOSE: Tables for behaviour and support data
-- ============================================================

USE customer_intelligence_platform;

-- Customer website/app activity tracking
CREATE TABLE customer_activity (
    activity_id     INT PRIMARY KEY AUTO_INCREMENT,
    customer_id     INT NOT NULL,
    activity_date   DATE NOT NULL,
    last_login      DATETIME,
    sessions        INT DEFAULT 0,
    pages_viewed    INT DEFAULT 0,
    time_spent_min  DECIMAL(6,2) DEFAULT 0,
    items_in_cart   INT DEFAULT 0,
    cart_abandoned  BOOLEAN DEFAULT FALSE,
    
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);

-- Customer support ticket tracking
CREATE TABLE support_tickets (
    ticket_id           INT PRIMARY KEY AUTO_INCREMENT,
    customer_id         INT NOT NULL,
    ticket_date         DATE NOT NULL,
    issue_type          ENUM('Billing', 'Product', 'Delivery', 
                             'Refund', 'Technical', 'Other') NOT NULL,
    priority            ENUM('Low', 'Medium', 'High', 'Critical') 
                        DEFAULT 'Medium',
    status              ENUM('Open', 'In Progress', 'Resolved', 'Closed') 
                        DEFAULT 'Open',
    resolution_days     INT,
    satisfaction_score  INT CHECK (satisfaction_score BETWEEN 1 AND 5),
    
    FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id)
);