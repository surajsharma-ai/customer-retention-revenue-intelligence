-- ============================================================
-- FILE: 02_Data_Generation/01_channels.sql
-- PURPOSE: Insert marketing channel data
-- SIMPLEST TABLE - Start here to build confidence
-- ============================================================

USE customer_intelligence_platform;

INSERT INTO dim_channel 
    (channel_name, channel_type, cost_per_acquisition) 
VALUES
    ('Google Ads',       'Paid',     850.00),
    ('Facebook Ads',     'Paid',     620.00),
    ('Instagram Ads',    'Paid',     580.00),
    ('YouTube Ads',      'Paid',     920.00),
    ('SEO Organic',      'Organic',  150.00),
    ('Blog Content',     'Organic',  200.00),
    ('Email Marketing',  'Owned',    80.00),
    ('Referral Program', 'Referral', 300.00),
    ('Affiliate',        'Partner',  450.00),
    ('Direct',           'Organic',  0.00);

-- Verify
SELECT * FROM dim_channel;