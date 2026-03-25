-- ============================================================
-- FILE: 01_Setup/02_dimension_tables.sql
-- PURPOSE: Create all dimension tables for star schema
-- RUN SECOND
-- ============================================================

USE customer_intelligence_platform;

-- ─────────────────────────────────────
-- TABLE 1: dim_channel
-- Must be created FIRST because dim_customer references it
-- ─────────────────────────────────────

CREATE TABLE dim_channel (
    channel_id            INT PRIMARY KEY AUTO_INCREMENT,
    channel_name          VARCHAR(50) NOT NULL,
    channel_type          VARCHAR(30) NOT NULL,
    cost_per_acquisition  DECIMAL(10,2),
    is_active             BOOLEAN DEFAULT TRUE
);