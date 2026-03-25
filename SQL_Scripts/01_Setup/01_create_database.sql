-- ============================================================
-- FILE: 01_Setup/01_create_database.sql
-- PURPOSE: Create the main database
-- RUN THIS FIRST
-- ============================================================

-- Create database
CREATE DATABASE IF NOT EXISTS customer_intelligence_platform;

-- Switch to this database
USE customer_intelligence_platform;

-- Verify you are in the right database
SELECT DATABASE();