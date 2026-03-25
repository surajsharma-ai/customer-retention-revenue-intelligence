-- ============================================================
-- FILE: 02_Data_Generation/02_products.sql
-- PURPOSE: Insert 50 realistic products across 5 categories
-- ============================================================

USE customer_intelligence_platform;

INSERT INTO dim_product 
    (product_name, category, sub_category, brand, 
     unit_price, cost_price, launch_date) 
VALUES
-- ═══ ELECTRONICS (10 products) ═══
('Wireless Earbuds Pro',    'Electronics', 'Audio',       'SoundMax',   2999.00, 1200.00, '2022-01-15'),
('Bluetooth Speaker 20W',   'Electronics', 'Audio',       'SoundMax',   3499.00, 1500.00, '2022-02-10'),
('Smart Watch Elite',       'Electronics', 'Wearables',   'TechFit',    5999.00, 2400.00, '2022-03-01'),
('Fitness Band V3',         'Electronics', 'Wearables',   'TechFit',    1999.00,  800.00, '2022-01-20'),
('Power Bank 20000mAh',     'Electronics', 'Accessories', 'ChargeUp',   1499.00,  600.00, '2022-04-15'),
('USB-C Hub 7-in-1',        'Electronics', 'Accessories', 'TechGear',   1299.00,  450.00, '2022-05-01'),
('Webcam 1080p',            'Electronics', 'Peripherals', 'ClearView',  2499.00,  900.00, '2022-03-15'),
('Mechanical Keyboard',     'Electronics', 'Peripherals', 'TypeMaster', 3999.00, 1600.00, '2022-06-01'),
('Gaming Mouse',            'Electronics', 'Peripherals', 'TypeMaster', 1799.00,  700.00, '2022-06-15'),
('Portable SSD 512GB',      'Electronics', 'Storage',     'DataVault',  4499.00, 2000.00, '2022-07-01'),

-- ═══ FASHION (10 products) ═══
('Cotton Casual Shirt',     'Fashion', 'Shirts',      'UrbanWear',    1299.00,  400.00, '2022-01-10'),
('Slim Fit Jeans',          'Fashion', 'Bottoms',     'DenimCo',      1799.00,  550.00, '2022-02-15'),
('Running Shoes Pro',       'Fashion', 'Footwear',    'StrideFit',    3499.00, 1200.00, '2022-03-20'),
('Leather Wallet Premium',  'Fashion', 'Accessories', 'CraftLeather',  999.00,  300.00, '2022-04-01'),
('Sunglasses UV400',        'Fashion', 'Accessories', 'ShadeKing',    1499.00,  400.00, '2022-05-10'),
('Formal Blazer',           'Fashion', 'Formal',      'EliteFit',     4999.00, 1800.00, '2022-06-01'),
('Sports T-Shirt',          'Fashion', 'Sportswear',  'ActiveZone',    799.00,  250.00, '2022-02-01'),
('Winter Jacket',           'Fashion', 'Outerwear',   'WarmWear',     3999.00, 1400.00, '2022-10-01'),
('Canvas Backpack',         'Fashion', 'Bags',        'PackIt',       1999.00,  700.00, '2022-03-15'),
('Analog Watch Classic',    'Fashion', 'Watches',     'TimeHouse',    2999.00, 1100.00, '2022-07-01'),

-- ═══ HOME & KITCHEN (10 products) ═══
('Non-stick Cookware Set',  'Home', 'Kitchen',    'CookEase',   2499.00,  900.00, '2022-01-25'),
('Air Purifier Mini',       'Home', 'Appliances', 'FreshAir',   5999.00, 2500.00, '2022-04-15'),
('Smart LED Bulb Pack',     'Home', 'Lighting',   'BrightHome',  899.00,  300.00, '2022-05-20'),
('Cotton Bedsheet King',    'Home', 'Bedding',    'SleepWell',  1499.00,  500.00, '2022-06-10'),
('Stainless Steel Bottle',  'Home', 'Kitchen',    'HydroSteel',  699.00,  200.00, '2022-02-28'),
('Yoga Mat Premium',        'Home', 'Fitness',    'FlexZone',   1299.00,  400.00, '2022-03-01'),
('Wall Clock Modern',       'Home', 'Decor',      'HomeStyle',   799.00,  250.00, '2022-07-15'),
('Table Lamp LED',          'Home', 'Lighting',   'BrightHome', 1199.00,  400.00, '2022-08-01'),
('Pressure Cooker 5L',      'Home', 'Kitchen',    'CookEase',   1899.00,  700.00, '2022-09-01'),
('Indoor Plant Set',        'Home', 'Decor',      'GreenLife',   999.00,  350.00, '2022-04-20'),

-- ═══ BOOKS & STATIONERY (10 products) ═══
('SQL Mastery Book',         'Books', 'Technical',  'TechPress',   599.00, 180.00, '2022-01-01'),
('Python Programming',       'Books', 'Technical',  'TechPress',   699.00, 200.00, '2022-02-01'),
('Business Analytics Guide', 'Books', 'Business',   'BizBooks',    499.00, 150.00, '2022-03-01'),
('Startup Playbook',         'Books', 'Business',   'BizBooks',    399.00, 120.00, '2022-04-01'),
('Premium Notebook A5',      'Books', 'Stationery', 'WriteRight',  299.00,  80.00, '2022-01-15'),
('Pen Set Executive',        'Books', 'Stationery', 'WriteRight',  499.00, 150.00, '2022-05-01'),
('Planner 2024',             'Books', 'Stationery', 'WriteRight',  399.00, 100.00, '2023-11-01'),
('Fiction Bestseller Pack',  'Books', 'Fiction',    'PageTurner',  899.00, 300.00, '2022-06-01'),
('Self Help Collection',     'Books', 'Self Help',  'MindGrow',    749.00, 250.00, '2022-07-01'),
('Art Supplies Kit',         'Books', 'Art',        'CreateArt',  1299.00, 450.00, '2022-08-01'),

-- ═══ HEALTH & BEAUTY (10 products) ═══
('Face Wash Gentle',       'Beauty', 'Skincare',  'GlowUp',       349.00, 100.00, '2022-01-10'),
('Moisturizer SPF 50',     'Beauty', 'Skincare',  'GlowUp',       599.00, 180.00, '2022-02-15'),
('Hair Oil Organic',       'Beauty', 'Haircare',  'NatureLock',   449.00, 130.00, '2022-03-20'),
('Perfume EDT 100ml',      'Beauty', 'Fragrance', 'ScentHouse',  1999.00, 600.00, '2022-04-25'),
('Vitamin C Serum',        'Beauty', 'Skincare',  'GlowUp',       799.00, 250.00, '2022-05-30'),
('Electric Toothbrush',    'Beauty', 'Oral Care', 'SmileBright', 1499.00, 500.00, '2022-06-15'),
('Protein Powder 1kg',     'Beauty', 'Nutrition', 'FitFuel',     1899.00, 700.00, '2022-07-20'),
('Multivitamin 60 Tabs',   'Beauty', 'Nutrition', 'HealthPlus',   599.00, 200.00, '2022-08-01'),
('Shampoo Anti-Dandruff',  'Beauty', 'Haircare',  'NatureLock',   399.00, 120.00, '2022-09-10'),
('Lip Balm SPF Pack',      'Beauty', 'Skincare',  'GlowUp',       249.00,  70.00, '2022-10-01');

-- Verify count
SELECT COUNT(*) AS total_products FROM dim_product;
SELECT category, COUNT(*) AS products_in_category 
FROM dim_product GROUP BY category;