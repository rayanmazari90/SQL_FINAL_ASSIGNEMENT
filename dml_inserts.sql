-- ============================================================
-- Fast-Food Restaurant - Sample Data (DML Inserts)
-- ============================================================
-- Strategic data to support all 5 business questions:
-- Q1: Top 3 favorite dishes
-- Q2: Revenue by payment method (card vs cash)
-- Q3: Average amount per purchase
-- Q4: Revenue & profit for last 12 months
-- Q5: Which ZIP code generates highest revenue
-- ============================================================

USE FASTFOOD_OP;

-- ============================================================
-- 1. CURRENCY DATA
-- ============================================================

INSERT INTO CURRENCY (CURRENCY_CODE, CURRENCY_NAME, SYMBOL) VALUES
('USD', 'US Dollar', '$'),
('EUR', 'Euro', '€'),
('CAD', 'Canadian Dollar', 'C$');

-- ============================================================
-- 2. PAYMENT TYPES
-- ============================================================

INSERT INTO PAYMENT_TYPE (PAYMENT_TYPE_NAME, PAYMENT_TYPE_DESC) VALUES
('Cash', 'Cash payment'),
('Credit Card', 'Credit/Debit card payment'),
('Digital Wallet', 'Mobile payment wallet');

-- ============================================================
-- 3. CARD TYPES
-- ============================================================

INSERT INTO CARD_TYPE (CARD_TYPE_NAME, CARD_TYPE_CODE) VALUES
('Visa', 'VISA'),
('MasterCard', 'MC'),
('American Express', 'AMEX'),
('Discover', 'DISC');

-- ============================================================
-- 4. MENU CATEGORIES
-- ============================================================

INSERT INTO CATEGORY (CATEGORY_NAME, CATEGORY_DESC, DISPLAY_ORDER) VALUES
('Burgers', 'Burgers and sandwiches', 1),
('Sides', 'Side dishes and appetizers', 2),
('Drinks', 'Beverages', 3),
('Desserts', 'Sweet treats', 4),
('Breakfast', 'Breakfast items', 5),
('Salads', 'Fresh salads', 6);

-- ============================================================
-- 5. ZIP CODES (Geographic diversity for Q5)
-- ============================================================

INSERT INTO ZIPCODE (ZIPCODE, CITY, STATE_CODE, COUNTRY_CODE) VALUES
('10001', 'New York', 'NY', 'US'),
('10002', 'New York', 'NY', 'US'),
('90210', 'Beverly Hills', 'CA', 'US'),
('90211', 'Beverly Hills', 'CA', 'US'),
('60601', 'Chicago', 'IL', 'US'),
('60602', 'Chicago', 'IL', 'US'),
('77001', 'Houston', 'TX', 'US'),
('33101', 'Miami', 'FL', 'US'),
('02101', 'Boston', 'MA', 'US'),
('98101', 'Seattle', 'WA', 'US');

-- ============================================================
-- 6. STORES (Restaurant locations)
-- ============================================================

INSERT INTO STORE (STORE_NAME, STORE_NUMBER, ADDRESS_LINE1, ZIPCODE_ID, PHONE, OPEN_DATE, IS_ACTIVE) VALUES
('Fast Bites Manhattan', 'FB001', '123 Broadway', 1, '212-555-0001', '2020-01-15', TRUE),
('Fast Bites Manhattan East', 'FB002', '456 5th Avenue', 2, '212-555-0002', '2020-03-20', TRUE),
('Fast Bites Beverly Hills', 'FB003', '789 Rodeo Drive', 3, '310-555-0003', '2020-06-10', TRUE),
('Fast Bites Chicago Loop', 'FB004', '321 Michigan Ave', 5, '312-555-0004', '2021-01-05', TRUE),
('Fast Bites Houston Downtown', 'FB005', '654 Main Street', 7, '713-555-0005', '2021-04-15', TRUE);

-- ============================================================
-- 7. CUSTOMERS (with diverse ZIP codes for Q5 analysis)
-- ============================================================

INSERT INTO CUSTOMER (FIRST_NAME, LAST_NAME, EMAIL, PHONE, ZIPCODE_ID, REGISTRATION_DATE) VALUES
-- New York customers
('John', 'Smith', 'john.smith@email.com', '212-555-1001', 1, '2022-01-10'),
('Emma', 'Johnson', 'emma.j@email.com', '212-555-1002', 1, '2022-02-15'),
('Michael', 'Brown', 'mbrown@email.com', '212-555-1003', 2, '2022-03-20'),
('Sarah', 'Davis', 'sdavis@email.com', '212-555-1004', 2, '2022-04-12'),
-- Beverly Hills customers (high-value area)
('David', 'Wilson', 'dwilson@email.com', '310-555-2001', 3, '2022-01-20'),
('Jennifer', 'Martinez', 'jmartinez@email.com', '310-555-2002', 3, '2022-02-25'),
('Robert', 'Anderson', 'randerson@email.com', '310-555-2003', 4, '2022-03-15'),
-- Chicago customers
('Lisa', 'Taylor', 'ltaylor@email.com', '312-555-3001', 5, '2022-05-10'),
('James', 'Thomas', 'jthomas@email.com', '312-555-3002', 6, '2022-06-15'),
-- Houston customers
('Mary', 'Jackson', 'mjackson@email.com', '713-555-4001', 7, '2022-07-20'),
-- Other locations
('Patricia', 'White', 'pwhite@email.com', '305-555-5001', 8, '2022-08-10'),
('Christopher', 'Harris', 'charris@email.com', '617-555-6001', 9, '2022-09-15'),
('Amanda', 'Clark', 'aclark@email.com', '206-555-7001', 10, '2022-10-20'),
-- Walk-in customers (will have NULL customer_id in some tickets)
('Guest', 'Customer', NULL, NULL, NULL, '2022-01-01');

-- ============================================================
-- 8. MENU ITEMS (with variety for Q1 favorites)
-- ============================================================

INSERT INTO MENU_ITEM (MENU_ITEM_NAME, MENU_ITEM_DESC, CATEGORY_ID, SKU, IS_ACTIVE) VALUES
-- Burgers (will be most popular for Q1)
('Classic Burger', 'Beef patty with lettuce, tomato, and special sauce', 1, 'BRG-001', TRUE),
('Cheeseburger', 'Classic burger with cheddar cheese', 1, 'BRG-002', TRUE),
('Double Burger', 'Two beef patties with all the fixings', 1, 'BRG-003', TRUE),
('Chicken Burger', 'Grilled chicken breast sandwich', 1, 'BRG-004', TRUE),
('Veggie Burger', 'Plant-based patty', 1, 'BRG-005', TRUE),
-- Sides (second most popular for Q1)
('French Fries', 'Crispy golden fries', 2, 'SID-001', TRUE),
('Onion Rings', 'Battered and fried onion rings', 2, 'SID-002', TRUE),
('Chicken Nuggets', '6-piece chicken nuggets', 2, 'SID-003', TRUE),
('Mozzarella Sticks', '4-piece mozzarella sticks', 2, 'SID-004', TRUE),
-- Drinks (third most popular for Q1)
('Coca-Cola', 'Medium soft drink', 3, 'DRK-001', TRUE),
('Diet Coke', 'Medium diet soft drink', 3, 'DRK-002', TRUE),
('Sprite', 'Medium lemon-lime drink', 3, 'DRK-003', TRUE),
('Orange Juice', 'Fresh orange juice', 3, 'DRK-004', TRUE),
('Coffee', 'Hot brewed coffee', 3, 'DRK-005', TRUE),
('Milkshake', 'Vanilla, chocolate, or strawberry', 3, 'DRK-006', TRUE),
-- Desserts
('Apple Pie', 'Warm apple pie', 4, 'DES-001', TRUE),
('Ice Cream Sundae', 'Vanilla ice cream with toppings', 4, 'DES-002', TRUE),
('Chocolate Chip Cookie', 'Freshly baked cookie', 4, 'DES-003', TRUE),
-- Breakfast
('Breakfast Burrito', 'Eggs, cheese, and sausage wrapped', 5, 'BRK-001', TRUE),
('Pancakes', 'Stack of 3 fluffy pancakes', 5, 'BRK-002', TRUE),
-- Salads
('Caesar Salad', 'Romaine with caesar dressing', 6, 'SAL-001', TRUE),
('Garden Salad', 'Mixed greens with vegetables', 6, 'SAL-002', TRUE);

-- ============================================================
-- 9. PRICES (with cost and sale price for profit calculation)
-- ============================================================

-- Get currency ID for USD
SET @usd_id = (SELECT CURRENCY_ID FROM CURRENCY WHERE CURRENCY_CODE = 'USD');

INSERT INTO PRICE (MENU_ITEM_ID, COST, SALE_PRICE, TAX_RATE, CURRENCY_ID, EFFECTIVE_DATE, IS_CURRENT) VALUES
-- Burgers (good profit margins)
(1, 3.00, 8.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Classic Burger
(2, 3.25, 9.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Cheeseburger
(3, 5.00, 12.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Double Burger
(4, 3.50, 9.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Chicken Burger
(5, 3.80, 10.49, 0.0800, @usd_id, '2023-01-01', TRUE), -- Veggie Burger
-- Sides
(6, 0.80, 3.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- French Fries
(7, 1.20, 4.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Onion Rings
(8, 2.00, 5.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Chicken Nuggets
(9, 1.50, 4.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Mozzarella Sticks
-- Drinks (highest margin items)
(10, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE), -- Coca-Cola
(11, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE), -- Diet Coke
(12, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE), -- Sprite
(13, 0.80, 3.49, 0.0800, @usd_id, '2023-01-01', TRUE), -- Orange Juice
(14, 0.40, 2.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Coffee
(15, 1.50, 4.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Milkshake
-- Desserts
(16, 0.90, 2.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Apple Pie
(17, 1.20, 3.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Ice Cream Sundae
(18, 0.50, 1.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Cookie
-- Breakfast
(19, 2.50, 6.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Breakfast Burrito
(20, 1.80, 5.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Pancakes
-- Salads
(21, 2.00, 7.99, 0.0800, @usd_id, '2023-01-01', TRUE), -- Caesar Salad
(22, 1.50, 6.99, 0.0800, @usd_id, '2023-01-01', TRUE); -- Garden Salad

-- ============================================================
-- 10. TICKETS (12 months of data for Q4)
-- ============================================================
-- Strategic distribution:
-- - Classic Burger (item 1) will be #1 favorite
-- - French Fries (item 6) will be #2 favorite  
-- - Coca-Cola (item 10) will be #3 favorite
-- - Mix of payment methods for Q2
-- - Varied totals for Q3
-- - Spread across 12 months for Q4
-- - Different ZIP codes for Q5
-- ============================================================

-- December 2023 (12 months ago)
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2023-12-001', '2023-12-01 12:30:00', 1, 1, 15.47, 1.24, 16.71, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2023-12-002', '2023-12-02 13:15:00', 1, 2, 12.48, 1.00, 13.48, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2023-12-003', '2023-12-05 18:45:00', 2, 3, 23.96, 1.92, 25.88, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2023-12-004', '2023-12-08 11:20:00', 3, 5, 35.92, 2.87, 38.79, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2023-12-005', '2023-12-10 19:30:00', 1, 1, 18.47, 1.48, 19.95, @usd_id, 'TAKEOUT', 'COMPLETED');

-- January 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-01-001', '2024-01-05 12:00:00', 1, 2, 14.98, 1.20, 16.18, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-01-002', '2024-01-08 13:30:00', 2, 4, 21.47, 1.72, 23.19, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-01-003', '2024-01-12 17:45:00', 3, 6, 42.94, 3.44, 46.38, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-01-004', '2024-01-15 12:30:00', 1, 1, 11.99, 0.96, 12.95, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-01-005', '2024-01-20 19:00:00', 4, 8, 28.45, 2.28, 30.73, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-01-006', '2024-01-25 14:15:00', 1, 3, 16.97, 1.36, 18.33, @usd_id, 'DINE_IN', 'COMPLETED');

-- February 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-02-001', '2024-02-03 11:45:00', 1, 1, 19.47, 1.56, 21.03, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-02-002', '2024-02-07 12:30:00', 2, 3, 25.46, 2.04, 27.50, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-02-003', '2024-02-10 18:00:00', 3, 5, 38.93, 3.11, 42.04, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-02-004', '2024-02-14 13:15:00', 1, 2, 22.97, 1.84, 24.81, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-02-005', '2024-02-18 17:30:00', 4, 9, 31.44, 2.52, 33.96, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-02-006', '2024-02-22 12:00:00', 1, 4, 14.48, 1.16, 15.64, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-02-007', '2024-02-28 19:45:00', 3, 7, 45.92, 3.67, 49.59, @usd_id, 'DINE_IN', 'COMPLETED');

-- March 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-03-001', '2024-03-02 12:15:00', 1, 1, 17.97, 1.44, 19.41, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-03-002', '2024-03-05 13:00:00', 2, 4, 20.47, 1.64, 22.11, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-03-003', '2024-03-08 18:30:00', 3, 6, 34.93, 2.79, 37.72, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-03-004', '2024-03-12 11:45:00', 1, 2, 13.98, 1.12, 15.10, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-03-005', '2024-03-15 19:15:00', 5, 10, 27.95, 2.24, 30.19, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-03-006', '2024-03-20 14:00:00', 1, 3, 15.97, 1.28, 17.25, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-03-007', '2024-03-25 12:30:00', 4, 8, 29.44, 2.36, 31.80, @usd_id, 'TAKEOUT', 'COMPLETED');

-- April 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-04-001', '2024-04-01 12:00:00', 1, 1, 16.48, 1.32, 17.80, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-04-002', '2024-04-05 13:45:00', 2, 3, 24.96, 2.00, 26.96, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-04-003', '2024-04-08 18:15:00', 3, 5, 41.92, 3.35, 45.27, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-04-004', '2024-04-12 11:30:00', 1, 2, 12.98, 1.04, 14.02, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-04-005', '2024-04-18 19:00:00', 4, 9, 33.43, 2.67, 36.10, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-04-006', '2024-04-22 14:30:00', 1, 4, 18.97, 1.52, 20.49, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-04-007', '2024-04-28 12:15:00', 3, 6, 36.93, 2.95, 39.88, @usd_id, 'TAKEOUT', 'COMPLETED');

-- May 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-05-001', '2024-05-03 12:30:00', 1, 1, 19.97, 1.60, 21.57, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-05-002', '2024-05-07 13:15:00', 2, 4, 22.47, 1.80, 24.27, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-05-003', '2024-05-10 18:45:00', 3, 5, 38.92, 3.11, 42.03, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-05-004', '2024-05-15 11:00:00', 1, 2, 14.48, 1.16, 15.64, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-05-005', '2024-05-20 19:30:00', 5, 10, 30.94, 2.48, 33.42, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-05-006', '2024-05-25 14:00:00', 1, 3, 17.47, 1.40, 18.87, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-05-007', '2024-05-30 12:45:00', 4, 8, 26.95, 2.16, 29.11, @usd_id, 'TAKEOUT', 'COMPLETED');

-- June 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-06-001', '2024-06-02 12:00:00', 1, 1, 15.98, 1.28, 17.26, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-06-002', '2024-06-06 13:30:00', 2, 3, 23.46, 1.88, 25.34, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-06-003', '2024-06-10 18:00:00', 3, 6, 40.91, 3.27, 44.18, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-06-004', '2024-06-14 11:45:00', 1, 2, 13.48, 1.08, 14.56, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-06-005', '2024-06-18 19:15:00', 4, 9, 32.44, 2.60, 35.04, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-06-006', '2024-06-22 14:30:00', 1, 4, 16.97, 1.36, 18.33, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-06-007', '2024-06-28 12:15:00', 3, 7, 44.92, 3.59, 48.51, @usd_id, 'TAKEOUT', 'COMPLETED');

-- July 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-07-001', '2024-07-01 12:30:00', 1, 1, 18.47, 1.48, 19.95, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-07-002', '2024-07-05 13:00:00', 2, 4, 21.96, 1.76, 23.72, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-07-003', '2024-07-08 18:30:00', 3, 5, 37.92, 3.03, 40.95, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-07-004', '2024-07-12 11:15:00', 1, 2, 12.98, 1.04, 14.02, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-07-005', '2024-07-18 19:00:00', 5, 10, 29.94, 2.40, 32.34, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-07-006', '2024-07-22 14:15:00', 1, 3, 15.47, 1.24, 16.71, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-07-007', '2024-07-28 12:45:00', 4, 8, 28.44, 2.28, 30.72, @usd_id, 'TAKEOUT', 'COMPLETED');

-- August 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-08-001', '2024-08-02 12:00:00', 1, 1, 17.47, 1.40, 18.87, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-08-002', '2024-08-06 13:45:00', 2, 3, 24.46, 1.96, 26.42, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-08-003', '2024-08-10 18:15:00', 3, 6, 39.92, 3.19, 43.11, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-08-004', '2024-08-14 11:30:00', 1, 2, 11.98, 0.96, 12.94, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-08-005', '2024-08-20 19:30:00', 4, 9, 31.43, 2.51, 33.94, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-08-006', '2024-08-24 14:00:00', 1, 4, 19.97, 1.60, 21.57, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-08-007', '2024-08-30 12:30:00', 3, 7, 43.91, 3.51, 47.42, @usd_id, 'TAKEOUT', 'COMPLETED');

-- September 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-09-001', '2024-09-03 12:15:00', 1, 1, 16.97, 1.36, 18.33, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-09-002', '2024-09-07 13:30:00', 2, 4, 23.96, 1.92, 25.88, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-09-003', '2024-09-10 18:45:00', 3, 5, 41.91, 3.35, 45.26, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-09-004', '2024-09-15 11:00:00', 1, 2, 13.48, 1.08, 14.56, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-09-005', '2024-09-20 19:15:00', 5, 10, 28.94, 2.32, 31.26, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-09-006', '2024-09-25 14:30:00', 1, 3, 18.47, 1.48, 19.95, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-09-007', '2024-09-28 12:00:00', 4, 8, 27.45, 2.20, 29.65, @usd_id, 'TAKEOUT', 'COMPLETED');

-- October 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-10-001', '2024-10-01 12:30:00', 1, 1, 19.46, 1.56, 21.02, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-10-002', '2024-10-05 13:15:00', 2, 3, 22.96, 1.84, 24.80, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-10-003', '2024-10-08 18:00:00', 3, 6, 38.91, 3.11, 42.02, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-10-004', '2024-10-12 11:45:00', 1, 2, 14.98, 1.20, 16.18, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-10-005', '2024-10-18 19:30:00', 4, 9, 34.43, 2.75, 37.18, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-10-006', '2024-10-22 14:00:00', 1, 4, 17.97, 1.44, 19.41, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-10-007', '2024-10-28 12:30:00', 3, 7, 46.90, 3.75, 50.65, @usd_id, 'TAKEOUT', 'COMPLETED');

-- November 2024
INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE, STATUS) VALUES
('TKT-2024-11-001', '2024-11-02 12:00:00', 1, 1, 18.97, 1.52, 20.49, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-11-002', '2024-11-06 13:30:00', 2, 4, 21.46, 1.72, 23.18, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-11-003', '2024-11-10 18:15:00', 3, 5, 40.92, 3.27, 44.19, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-11-004', '2024-11-14 11:30:00', 1, 2, 12.48, 1.00, 13.48, @usd_id, 'TAKEOUT', 'COMPLETED'),
('TKT-2024-11-005', '2024-11-18 19:00:00', 5, 10, 32.93, 2.63, 35.56, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-11-006', '2024-11-22 14:15:00', 1, 3, 16.47, 1.32, 17.79, @usd_id, 'DINE_IN', 'COMPLETED'),
('TKT-2024-11-007', '2024-11-26 12:45:00', 4, 8, 29.94, 2.40, 32.34, @usd_id, 'TAKEOUT', 'COMPLETED');

-- ============================================================
-- 11. TICKET_ITEMS (strategic distribution for Q1 favorites)
-- ============================================================
-- Target distribution for Q1 (Top 3 favorites):
-- #1: Classic Burger (item 1) - most ordered
-- #2: French Fries (item 6) - second most
-- #3: Coca-Cola (item 10) - third most
-- ============================================================

-- December 2023 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
-- TKT-2023-12-001
(1, 1, 1, 1, 1, 8.99, 8.99),   -- Classic Burger
(1, 2, 6, 6, 1, 3.49, 3.49),   -- Fries
(1, 3, 10, 10, 1, 2.49, 2.49), -- Coke
-- TKT-2023-12-002
(2, 1, 2, 2, 1, 9.49, 9.49),   -- Cheeseburger
(2, 2, 10, 10, 1, 2.49, 2.49), -- Coke
-- TKT-2023-12-003
(3, 1, 1, 1, 2, 8.99, 17.98),  -- Classic Burger x2
(3, 2, 6, 6, 2, 3.49, 6.98),   -- Fries x2
-- TKT-2023-12-004
(4, 1, 3, 3, 2, 12.99, 25.98), -- Double Burger x2
(4, 2, 6, 6, 2, 3.49, 6.98),   -- Fries x2
(4, 3, 10, 10, 2, 2.49, 4.98), -- Coke x2
-- TKT-2023-12-005
(5, 1, 1, 1, 1, 8.99, 8.99),   -- Classic Burger
(5, 2, 6, 6, 1, 3.49, 3.49),   -- Fries
(5, 3, 8, 8, 1, 5.99, 5.99);   -- Nuggets

-- January 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
-- TKT-2024-01-001
(6, 1, 1, 1, 1, 8.99, 8.99),
(6, 2, 6, 6, 1, 3.49, 3.49),
(6, 3, 10, 10, 1, 2.49, 2.49),
-- TKT-2024-01-002
(7, 1, 1, 1, 1, 8.99, 8.99),
(7, 2, 6, 6, 1, 3.49, 3.49),
(7, 3, 8, 8, 1, 5.99, 5.99),
(7, 4, 10, 10, 1, 2.49, 2.49),
-- TKT-2024-01-003
(8, 1, 3, 3, 2, 12.99, 25.98),
(8, 2, 6, 6, 2, 3.49, 6.98),
(8, 3, 10, 10, 2, 2.49, 4.98),
(8, 4, 16, 16, 2, 2.99, 5.98),
-- TKT-2024-01-004
(9, 1, 1, 1, 1, 8.99, 8.99),
(9, 2, 10, 10, 1, 2.49, 2.49),
-- TKT-2024-01-005
(10, 1, 2, 2, 2, 9.49, 18.98),
(10, 2, 6, 6, 2, 3.49, 6.98),
(10, 3, 10, 10, 1, 2.49, 2.49),
-- TKT-2024-01-006
(11, 1, 1, 1, 1, 8.99, 8.99),
(11, 2, 6, 6, 1, 3.49, 3.49),
(11, 3, 12, 12, 1, 2.49, 2.49);

-- February 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(12, 1, 1, 1, 1, 8.99, 8.99),
(12, 2, 6, 6, 1, 3.49, 3.49),
(12, 3, 10, 10, 1, 2.49, 2.49),
(12, 4, 18, 18, 2, 1.99, 3.98),
(13, 1, 2, 2, 1, 9.49, 9.49),
(13, 2, 6, 6, 1, 3.49, 3.49),
(13, 3, 8, 8, 1, 5.99, 5.99),
(13, 4, 10, 10, 1, 2.49, 2.49),
(13, 5, 16, 16, 1, 2.99, 2.99),
(14, 1, 1, 1, 2, 8.99, 17.98),
(14, 2, 6, 6, 2, 3.49, 6.98),
(14, 3, 10, 10, 2, 2.49, 4.98),
(14, 4, 15, 15, 2, 4.99, 9.98),
(15, 1, 3, 3, 1, 12.99, 12.99),
(15, 2, 6, 6, 1, 3.49, 3.49),
(15, 3, 8, 8, 1, 5.99, 5.99),
(15, 4, 10, 10, 1, 2.49, 2.49),
(16, 1, 1, 1, 2, 8.99, 17.98),
(16, 2, 6, 6, 2, 3.49, 6.98),
(16, 3, 10, 10, 2, 2.49, 4.98),
(17, 1, 1, 1, 1, 8.99, 8.99),
(17, 2, 6, 6, 1, 3.49, 3.49),
(17, 3, 10, 10, 1, 2.49, 2.49),
(18, 1, 3, 3, 2, 12.99, 25.98),
(18, 2, 6, 6, 2, 3.49, 6.98),
(18, 3, 10, 10, 2, 2.49, 4.98),
(18, 4, 17, 17, 2, 3.99, 7.98);

-- March 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(19, 1, 1, 1, 1, 8.99, 8.99),
(19, 2, 6, 6, 1, 3.49, 3.49),
(19, 3, 10, 10, 1, 2.49, 2.49),
(19, 4, 18, 18, 1, 1.99, 1.99),
(20, 1, 2, 2, 1, 9.49, 9.49),
(20, 2, 6, 6, 1, 3.49, 3.49),
(20, 3, 10, 10, 1, 2.49, 2.49),
(20, 4, 18, 18, 2, 1.99, 3.98),
(21, 1, 1, 1, 2, 8.99, 17.98),
(21, 2, 6, 6, 2, 3.49, 6.98),
(21, 3, 10, 10, 2, 2.49, 4.98),
(21, 4, 16, 16, 1, 2.99, 2.99),
(22, 1, 1, 1, 1, 8.99, 8.99),
(22, 2, 6, 6, 1, 3.49, 3.49),
(22, 3, 12, 12, 1, 2.49, 2.49),
(23, 1, 2, 2, 1, 9.49, 9.49),
(23, 2, 6, 6, 1, 3.49, 3.49),
(23, 3, 8, 8, 1, 5.99, 5.99),
(23, 4, 10, 10, 1, 2.49, 2.49),
(23, 5, 8, 8, 1, 5.99, 5.99),
(24, 1, 1, 1, 1, 8.99, 8.99),
(24, 2, 6, 6, 1, 3.49, 3.49),
(24, 3, 10, 10, 1, 2.49, 2.49),
(25, 1, 4, 4, 2, 9.99, 19.98),
(25, 2, 6, 6, 2, 3.49, 6.98),
(25, 3, 10, 10, 1, 2.49, 2.49);

-- April 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(26, 1, 1, 1, 1, 8.99, 8.99),
(26, 2, 6, 6, 1, 3.49, 3.49),
(26, 3, 10, 10, 1, 2.49, 2.49),
(27, 1, 1, 1, 1, 8.99, 8.99),
(27, 2, 6, 6, 1, 3.49, 3.49),
(27, 3, 8, 8, 1, 5.99, 5.99),
(27, 4, 10, 10, 1, 2.49, 2.49),
(27, 5, 16, 16, 1, 2.99, 2.99),
(28, 1, 3, 3, 2, 12.99, 25.98),
(28, 2, 6, 6, 2, 3.49, 6.98),
(28, 3, 10, 10, 2, 2.49, 4.98),
(28, 4, 15, 15, 1, 4.99, 4.99),
(29, 1, 1, 1, 1, 8.99, 8.99),
(29, 2, 6, 6, 1, 3.49, 3.49),
(30, 1, 2, 2, 1, 9.49, 9.49),
(30, 2, 6, 6, 1, 3.49, 3.49),
(30, 3, 8, 8, 1, 5.99, 5.99),
(30, 4, 10, 10, 2, 2.49, 4.98),
(30, 5, 17, 17, 2, 3.99, 7.98),
(31, 1, 1, 1, 1, 8.99, 8.99),
(31, 2, 6, 6, 1, 3.49, 3.49),
(31, 3, 8, 8, 1, 5.99, 5.99),
(32, 1, 3, 3, 2, 12.99, 25.98),
(32, 2, 6, 6, 2, 3.49, 6.98),
(32, 3, 10, 10, 1, 2.49, 2.49);

-- May 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(33, 1, 1, 1, 1, 8.99, 8.99),
(33, 2, 6, 6, 1, 3.49, 3.49),
(33, 3, 10, 10, 1, 2.49, 2.49),
(33, 4, 18, 18, 2, 1.99, 3.98),
(34, 1, 2, 2, 1, 9.49, 9.49),
(34, 2, 6, 6, 1, 3.49, 3.49),
(34, 3, 10, 10, 1, 2.49, 2.49),
(34, 4, 8, 8, 1, 5.99, 5.99),
(35, 1, 1, 1, 2, 8.99, 17.98),
(35, 2, 6, 6, 2, 3.49, 6.98),
(35, 3, 10, 10, 2, 2.49, 4.98),
(35, 4, 15, 15, 2, 4.99, 9.98),
(36, 1, 1, 1, 1, 8.99, 8.99),
(36, 2, 6, 6, 1, 3.49, 3.49),
(36, 3, 10, 10, 1, 2.49, 2.49),
(37, 1, 4, 4, 2, 9.99, 19.98),
(37, 2, 6, 6, 2, 3.49, 6.98),
(37, 3, 10, 10, 1, 2.49, 2.49),
(38, 1, 1, 1, 1, 8.99, 8.99),
(38, 2, 6, 6, 1, 3.49, 3.49),
(38, 3, 10, 10, 1, 2.49, 2.49),
(38, 4, 18, 18, 1, 1.99, 1.99),
(39, 1, 2, 2, 1, 9.49, 9.49),
(39, 2, 6, 6, 1, 3.49, 3.49),
(39, 3, 10, 10, 2, 2.49, 4.98),
(39, 4, 17, 17, 2, 3.99, 7.98);

-- June 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(40, 1, 1, 1, 1, 8.99, 8.99),
(40, 2, 6, 6, 1, 3.49, 3.49),
(40, 3, 10, 10, 1, 2.49, 2.49),
(41, 1, 2, 2, 1, 9.49, 9.49),
(41, 2, 6, 6, 1, 3.49, 3.49),
(41, 3, 10, 10, 1, 2.49, 2.49),
(41, 4, 8, 8, 1, 5.99, 5.99),
(42, 1, 3, 3, 2, 12.99, 25.98),
(42, 2, 6, 6, 2, 3.49, 6.98),
(42, 3, 10, 10, 2, 2.49, 4.98),
(42, 4, 16, 16, 1, 2.99, 2.99),
(43, 1, 1, 1, 1, 8.99, 8.99),
(43, 2, 6, 6, 1, 3.49, 3.49),
(43, 3, 12, 12, 1, 2.49, 2.49),
(44, 1, 1, 1, 2, 8.99, 17.98),
(44, 2, 6, 6, 2, 3.49, 6.98),
(44, 3, 10, 10, 2, 2.49, 4.98),
(44, 4, 16, 16, 1, 2.99, 2.99),
(45, 1, 1, 1, 1, 8.99, 8.99),
(45, 2, 6, 6, 1, 3.49, 3.49),
(45, 3, 10, 10, 1, 2.49, 2.49),
(46, 1, 3, 3, 2, 12.99, 25.98),
(46, 2, 6, 6, 2, 3.49, 6.98),
(46, 3, 10, 10, 2, 2.49, 4.98),
(46, 4, 15, 15, 2, 4.99, 9.98);

-- July 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(47, 1, 1, 1, 1, 8.99, 8.99),
(47, 2, 6, 6, 1, 3.49, 3.49),
(47, 3, 10, 10, 1, 2.49, 2.49),
(47, 4, 18, 18, 1, 1.99, 1.99),
(48, 1, 2, 2, 1, 9.49, 9.49),
(48, 2, 6, 6, 1, 3.49, 3.49),
(48, 3, 10, 10, 1, 2.49, 2.49),
(48, 4, 8, 8, 1, 5.99, 5.99),
(49, 1, 1, 1, 2, 8.99, 17.98),
(49, 2, 6, 6, 2, 3.49, 6.98),
(49, 3, 10, 10, 2, 2.49, 4.98),
(49, 4, 17, 17, 1, 3.99, 3.99),
(50, 1, 1, 1, 1, 8.99, 8.99),
(50, 2, 6, 6, 1, 3.49, 3.49),
(51, 1, 4, 4, 2, 9.99, 19.98),
(51, 2, 6, 6, 2, 3.49, 6.98),
(51, 3, 10, 10, 1, 2.49, 2.49),
(52, 1, 1, 1, 1, 8.99, 8.99),
(52, 2, 6, 6, 1, 3.49, 3.49),
(52, 3, 10, 10, 1, 2.49, 2.49),
(53, 1, 2, 2, 1, 9.49, 9.49),
(53, 2, 6, 6, 1, 3.49, 3.49),
(53, 3, 10, 10, 2, 2.49, 4.98),
(53, 4, 8, 8, 1, 5.99, 5.99),
(53, 5, 16, 16, 1, 2.99, 2.99);

-- August 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(54, 1, 1, 1, 1, 8.99, 8.99),
(54, 2, 6, 6, 1, 3.49, 3.49),
(54, 3, 10, 10, 1, 2.49, 2.49),
(55, 1, 2, 2, 1, 9.49, 9.49),
(55, 2, 6, 6, 1, 3.49, 3.49),
(55, 3, 10, 10, 1, 2.49, 2.49),
(55, 4, 8, 8, 1, 5.99, 5.99),
(56, 1, 1, 1, 2, 8.99, 17.98),
(56, 2, 6, 6, 2, 3.49, 6.98),
(56, 3, 10, 10, 2, 2.49, 4.98),
(56, 4, 15, 15, 2, 4.99, 9.98),
(57, 1, 1, 1, 1, 8.99, 8.99),
(57, 2, 10, 10, 1, 2.49, 2.49),
(58, 1, 1, 1, 2, 8.99, 17.98),
(58, 2, 6, 6, 2, 3.49, 6.98),
(58, 3, 10, 10, 1, 2.49, 2.49),
(59, 1, 1, 1, 1, 8.99, 8.99),
(59, 2, 6, 6, 1, 3.49, 3.49),
(59, 3, 10, 10, 1, 2.49, 2.49),
(59, 4, 18, 18, 2, 1.99, 3.98),
(60, 1, 3, 3, 2, 12.99, 25.98),
(60, 2, 6, 6, 2, 3.49, 6.98),
(60, 3, 10, 10, 2, 2.49, 4.98),
(60, 4, 17, 17, 1, 3.99, 3.99);

-- September 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(61, 1, 1, 1, 1, 8.99, 8.99),
(61, 2, 6, 6, 1, 3.49, 3.49),
(61, 3, 10, 10, 1, 2.49, 2.49),
(62, 1, 2, 2, 1, 9.49, 9.49),
(62, 2, 6, 6, 1, 3.49, 3.49),
(62, 3, 10, 10, 1, 2.49, 2.49),
(62, 4, 8, 8, 1, 5.99, 5.99),
(63, 1, 3, 3, 2, 12.99, 25.98),
(63, 2, 6, 6, 2, 3.49, 6.98),
(63, 3, 10, 10, 2, 2.49, 4.98),
(63, 4, 16, 16, 1, 2.99, 2.99),
(64, 1, 1, 1, 1, 8.99, 8.99),
(64, 2, 6, 6, 1, 3.49, 3.49),
(64, 3, 12, 12, 1, 2.49, 2.49),
(65, 1, 4, 4, 2, 9.99, 19.98),
(65, 2, 6, 6, 2, 3.49, 6.98),
(65, 3, 10, 10, 1, 2.49, 2.49),
(66, 1, 1, 1, 1, 8.99, 8.99),
(66, 2, 6, 6, 1, 3.49, 3.49),
(66, 3, 10, 10, 1, 2.49, 2.49),
(66, 4, 18, 18, 1, 1.99, 1.99),
(67, 1, 2, 2, 1, 9.49, 9.49),
(67, 2, 6, 6, 1, 3.49, 3.49),
(67, 3, 10, 10, 2, 2.49, 4.98),
(67, 4, 8, 8, 1, 5.99, 5.99),
(67, 5, 16, 16, 1, 2.99, 2.99);

-- October 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(68, 1, 1, 1, 1, 8.99, 8.99),
(68, 2, 6, 6, 1, 3.49, 3.49),
(68, 3, 10, 10, 1, 2.49, 2.49),
(68, 4, 18, 18, 2, 1.99, 3.98),
(69, 1, 2, 2, 1, 9.49, 9.49),
(69, 2, 6, 6, 1, 3.49, 3.49),
(69, 3, 10, 10, 1, 2.49, 2.49),
(69, 4, 8, 8, 1, 5.99, 5.99),
(70, 1, 1, 1, 2, 8.99, 17.98),
(70, 2, 6, 6, 2, 3.49, 6.98),
(70, 3, 10, 10, 2, 2.49, 4.98),
(70, 4, 15, 15, 1, 4.99, 4.99),
(71, 1, 1, 1, 1, 8.99, 8.99),
(71, 2, 6, 6, 1, 3.49, 3.49),
(71, 3, 10, 10, 1, 2.49, 2.49),
(72, 1, 1, 1, 2, 8.99, 17.98),
(72, 2, 6, 6, 2, 3.49, 6.98),
(72, 3, 10, 10, 2, 2.49, 4.98),
(72, 4, 17, 17, 1, 3.99, 3.99),
(73, 1, 1, 1, 1, 8.99, 8.99),
(73, 2, 6, 6, 1, 3.49, 3.49),
(73, 3, 10, 10, 1, 2.49, 2.49),
(74, 1, 3, 3, 2, 12.99, 25.98),
(74, 2, 6, 6, 2, 3.49, 6.98),
(74, 3, 10, 10, 2, 2.49, 4.98),
(74, 4, 15, 15, 2, 4.99, 9.98);

-- November 2024 tickets
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
(75, 1, 1, 1, 1, 8.99, 8.99),
(75, 2, 6, 6, 1, 3.49, 3.49),
(75, 3, 10, 10, 1, 2.49, 2.49),
(75, 4, 18, 18, 1, 1.99, 1.99),
(76, 1, 2, 2, 1, 9.49, 9.49),
(76, 2, 6, 6, 1, 3.49, 3.49),
(76, 3, 10, 10, 1, 2.49, 2.49),
(76, 4, 8, 8, 1, 5.99, 5.99),
(77, 1, 1, 1, 2, 8.99, 17.98),
(77, 2, 6, 6, 2, 3.49, 6.98),
(77, 3, 10, 10, 2, 2.49, 4.98),
(77, 4, 15, 15, 2, 4.99, 9.98),
(78, 1, 1, 1, 1, 8.99, 8.99),
(78, 2, 10, 10, 1, 2.49, 2.49),
(79, 1, 4, 4, 2, 9.99, 19.98),
(79, 2, 6, 6, 2, 3.49, 6.98),
(79, 3, 10, 10, 1, 2.49, 2.49),
(80, 1, 1, 1, 1, 8.99, 8.99),
(80, 2, 6, 6, 1, 3.49, 3.49),
(80, 3, 10, 10, 1, 2.49, 2.49),
(81, 1, 2, 2, 1, 9.49, 9.49),
(81, 2, 6, 6, 1, 3.49, 3.49),
(81, 3, 10, 10, 2, 2.49, 4.98),
(81, 4, 8, 8, 1, 5.99, 5.99),
(81, 5, 17, 17, 1, 3.99, 3.99);

-- ============================================================
-- 12. PAYMENTS (mixed methods for Q2)
-- ============================================================
-- Payment type distribution:
-- - Cash: ~30%
-- - Visa: ~35%
-- - MasterCard: ~25%
-- - Amex: ~10%
-- ============================================================

SET @cash_type = (SELECT PAYMENT_TYPE_ID FROM PAYMENT_TYPE WHERE PAYMENT_TYPE_NAME = 'Cash');
SET @card_type = (SELECT PAYMENT_TYPE_ID FROM PAYMENT_TYPE WHERE PAYMENT_TYPE_NAME = 'Credit Card');
SET @visa_id = (SELECT CARD_TYPE_ID FROM CARD_TYPE WHERE CARD_TYPE_NAME = 'Visa');
SET @mc_id = (SELECT CARD_TYPE_ID FROM CARD_TYPE WHERE CARD_TYPE_NAME = 'MasterCard');
SET @amex_id = (SELECT CARD_TYPE_ID FROM CARD_TYPE WHERE CARD_TYPE_NAME = 'American Express');

-- December 2023
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(1, @card_type, @visa_id, 16.71, @usd_id, '4321', 'AUTH-001', 'APPROVED'),
(2, @cash_type, NULL, 13.48, @usd_id, NULL, NULL, 'APPROVED'),
(3, @card_type, @mc_id, 25.88, @usd_id, '5678', 'AUTH-002', 'APPROVED'),
(4, @card_type, @amex_id, 38.79, @usd_id, '9012', 'AUTH-003', 'APPROVED'),
(5, @card_type, @visa_id, 19.95, @usd_id, '3456', 'AUTH-004', 'APPROVED');

-- January 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(6, @cash_type, NULL, 16.18, @usd_id, NULL, NULL, 'APPROVED'),
(7, @card_type, @visa_id, 23.19, @usd_id, '7890', 'AUTH-005', 'APPROVED'),
(8, @card_type, @amex_id, 46.38, @usd_id, '2345', 'AUTH-006', 'APPROVED'),
(9, @cash_type, NULL, 12.95, @usd_id, NULL, NULL, 'APPROVED'),
(10, @card_type, @mc_id, 30.73, @usd_id, '6789', 'AUTH-007', 'APPROVED'),
(11, @card_type, @visa_id, 18.33, @usd_id, '1234', 'AUTH-008', 'APPROVED');

-- February 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(12, @card_type, @visa_id, 21.03, @usd_id, '5432', 'AUTH-009', 'APPROVED'),
(13, @card_type, @mc_id, 27.50, @usd_id, '9876', 'AUTH-010', 'APPROVED'),
(14, @card_type, @amex_id, 42.04, @usd_id, '2468', 'AUTH-011', 'APPROVED'),
(15, @card_type, @visa_id, 24.81, @usd_id, '1357', 'AUTH-012', 'APPROVED'),
(16, @cash_type, NULL, 33.96, @usd_id, NULL, NULL, 'APPROVED'),
(17, @card_type, @mc_id, 15.64, @usd_id, '3579', 'AUTH-013', 'APPROVED'),
(18, @card_type, @visa_id, 49.59, @usd_id, '8024', 'AUTH-014', 'APPROVED');

-- March 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(19, @cash_type, NULL, 19.41, @usd_id, NULL, NULL, 'APPROVED'),
(20, @card_type, @visa_id, 22.11, @usd_id, '4680', 'AUTH-015', 'APPROVED'),
(21, @card_type, @mc_id, 37.72, @usd_id, '1593', 'AUTH-016', 'APPROVED'),
(22, @cash_type, NULL, 15.10, @usd_id, NULL, NULL, 'APPROVED'),
(23, @card_type, @visa_id, 30.19, @usd_id, '7531', 'AUTH-017', 'APPROVED'),
(24, @card_type, @mc_id, 17.25, @usd_id, '9513', 'AUTH-018', 'APPROVED'),
(25, @card_type, @visa_id, 31.80, @usd_id, '2461', 'AUTH-019', 'APPROVED');

-- April 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(26, @card_type, @visa_id, 17.80, @usd_id, '8642', 'AUTH-020', 'APPROVED'),
(27, @card_type, @mc_id, 26.96, @usd_id, '3698', 'AUTH-021', 'APPROVED'),
(28, @card_type, @amex_id, 45.27, @usd_id, '1472', 'AUTH-022', 'APPROVED'),
(29, @cash_type, NULL, 14.02, @usd_id, NULL, NULL, 'APPROVED'),
(30, @card_type, @visa_id, 36.10, @usd_id, '9517', 'AUTH-023', 'APPROVED'),
(31, @card_type, @mc_id, 20.49, @usd_id, '7539', 'AUTH-024', 'APPROVED'),
(32, @card_type, @visa_id, 39.88, @usd_id, '3571', 'AUTH-025', 'APPROVED');

-- May 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(33, @cash_type, NULL, 21.57, @usd_id, NULL, NULL, 'APPROVED'),
(34, @card_type, @visa_id, 24.27, @usd_id, '2589', 'AUTH-026', 'APPROVED'),
(35, @card_type, @mc_id, 42.03, @usd_id, '1478', 'AUTH-027', 'APPROVED'),
(36, @cash_type, NULL, 15.64, @usd_id, NULL, NULL, 'APPROVED'),
(37, @card_type, @visa_id, 33.42, @usd_id, '3691', 'AUTH-028', 'APPROVED'),
(38, @card_type, @mc_id, 18.87, @usd_id, '8520', 'AUTH-029', 'APPROVED'),
(39, @card_type, @amex_id, 29.11, @usd_id, '7413', 'AUTH-030', 'APPROVED');

-- June 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(40, @card_type, @visa_id, 17.26, @usd_id, '9632', 'AUTH-031', 'APPROVED'),
(41, @card_type, @mc_id, 25.34, @usd_id, '1596', 'AUTH-032', 'APPROVED'),
(42, @card_type, @visa_id, 44.18, @usd_id, '7534', 'AUTH-033', 'APPROVED'),
(43, @cash_type, NULL, 14.56, @usd_id, NULL, NULL, 'APPROVED'),
(44, @card_type, @visa_id, 35.04, @usd_id, '8529', 'AUTH-034', 'APPROVED'),
(45, @cash_type, NULL, 18.33, @usd_id, NULL, NULL, 'APPROVED'),
(46, @card_type, @amex_id, 48.51, @usd_id, '3648', 'AUTH-035', 'APPROVED');

-- July 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(47, @card_type, @visa_id, 19.95, @usd_id, '9518', 'AUTH-036', 'APPROVED'),
(48, @card_type, @mc_id, 23.72, @usd_id, '2467', 'AUTH-037', 'APPROVED'),
(49, @card_type, @visa_id, 40.95, @usd_id, '7418', 'AUTH-038', 'APPROVED'),
(50, @cash_type, NULL, 14.02, @usd_id, NULL, NULL, 'APPROVED'),
(51, @card_type, @mc_id, 32.34, @usd_id, '9637', 'AUTH-039', 'APPROVED'),
(52, @cash_type, NULL, 16.71, @usd_id, NULL, NULL, 'APPROVED'),
(53, @card_type, @visa_id, 30.72, @usd_id, '1590', 'AUTH-040', 'APPROVED');

-- August 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(54, @card_type, @visa_id, 18.87, @usd_id, '3584', 'AUTH-041', 'APPROVED'),
(55, @card_type, @mc_id, 26.42, @usd_id, '7596', 'AUTH-042', 'APPROVED'),
(56, @card_type, @amex_id, 43.11, @usd_id, '9514', 'AUTH-043', 'APPROVED'),
(57, @cash_type, NULL, 12.94, @usd_id, NULL, NULL, 'APPROVED'),
(58, @card_type, @visa_id, 33.94, @usd_id, '1573', 'AUTH-044', 'APPROVED'),
(59, @card_type, @mc_id, 21.57, @usd_id, '3597', 'AUTH-045', 'APPROVED'),
(60, @card_type, @visa_id, 47.42, @usd_id, '8526', 'AUTH-046', 'APPROVED');

-- September 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(61, @cash_type, NULL, 18.33, @usd_id, NULL, NULL, 'APPROVED'),
(62, @card_type, @visa_id, 25.88, @usd_id, '9526', 'AUTH-047', 'APPROVED'),
(63, @card_type, @mc_id, 45.26, @usd_id, '7418', 'AUTH-048', 'APPROVED'),
(64, @cash_type, NULL, 14.56, @usd_id, NULL, NULL, 'APPROVED'),
(65, @card_type, @visa_id, 31.26, @usd_id, '1597', 'AUTH-049', 'APPROVED'),
(66, @card_type, @mc_id, 19.95, @usd_id, '3529', 'AUTH-050', 'APPROVED'),
(67, @card_type, @amex_id, 29.65, @usd_id, '8514', 'AUTH-051', 'APPROVED');

-- October 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(68, @card_type, @visa_id, 21.02, @usd_id, '9530', 'AUTH-052', 'APPROVED'),
(69, @card_type, @mc_id, 24.80, @usd_id, '3594', 'AUTH-053', 'APPROVED'),
(70, @card_type, @visa_id, 42.02, @usd_id, '7529', 'AUTH-054', 'APPROVED'),
(71, @cash_type, NULL, 16.18, @usd_id, NULL, NULL, 'APPROVED'),
(72, @card_type, @mc_id, 37.18, @usd_id, '1584', 'AUTH-055', 'APPROVED'),
(73, @card_type, @visa_id, 19.41, @usd_id, '9585', 'AUTH-056', 'APPROVED'),
(74, @card_type, @amex_id, 50.65, @usd_id, '3529', 'AUTH-057', 'APPROVED');

-- November 2024
INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS) VALUES
(75, @card_type, @visa_id, 20.49, @usd_id, '7596', 'AUTH-058', 'APPROVED'),
(76, @card_type, @mc_id, 23.18, @usd_id, '9541', 'AUTH-059', 'APPROVED'),
(77, @card_type, @visa_id, 44.19, @usd_id, '3587', 'AUTH-060', 'APPROVED'),
(78, @cash_type, NULL, 13.48, @usd_id, NULL, NULL, 'APPROVED'),
(79, @card_type, @visa_id, 35.56, @usd_id, '1598', 'AUTH-061', 'APPROVED'),
(80, @cash_type, NULL, 17.79, @usd_id, NULL, NULL, 'APPROVED'),
(81, @card_type, @amex_id, 32.34, @usd_id, '7530', 'AUTH-062', 'APPROVED');

-- ============================================================
-- DATA VERIFICATION QUERIES
-- ============================================================

-- Show row counts
SELECT 'CURRENCY' AS TABLE_NAME, COUNT(*) AS ROW_COUNT FROM CURRENCY
UNION ALL
SELECT 'PAYMENT_TYPE', COUNT(*) FROM PAYMENT_TYPE
UNION ALL
SELECT 'CARD_TYPE', COUNT(*) FROM CARD_TYPE
UNION ALL
SELECT 'CATEGORY', COUNT(*) FROM CATEGORY
UNION ALL
SELECT 'ZIPCODE', COUNT(*) FROM ZIPCODE
UNION ALL
SELECT 'STORE', COUNT(*) FROM STORE
UNION ALL
SELECT 'CUSTOMER', COUNT(*) FROM CUSTOMER
UNION ALL
SELECT 'MENU_ITEM', COUNT(*) FROM MENU_ITEM
UNION ALL
SELECT 'PRICE', COUNT(*) FROM PRICE
UNION ALL
SELECT 'TICKET', COUNT(*) FROM TICKET
UNION ALL
SELECT 'TICKET_ITEM', COUNT(*) FROM TICKET_ITEM
UNION ALL
SELECT 'PAYMENT', COUNT(*) FROM PAYMENT;

SELECT 'Sample data inserted successfully!' AS STATUS;

