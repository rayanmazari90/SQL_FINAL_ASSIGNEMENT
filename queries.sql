-- ============================================================
-- Fast-Food Restaurant - Business Intelligence Queries
-- ============================================================
-- Course: SQL-Based Data Architectures
-- Database: FASTFOOD_OP
-- ============================================================

USE FASTFOOD_OP;

-- ============================================================
-- Q1: Customer's Top 3 Favorite Dishes
-- ============================================================
-- Business Question: What are the 3 most popular menu items
-- by total quantity ordered?
--
-- Approach:
-- - Join TICKET_ITEM with MENU_ITEM to get dish names
-- - Group by menu item
-- - Sum the quantities ordered
-- - Order by total quantity descending
-- - Limit to top 3 results
-- ============================================================

SELECT 
    m.MENU_ITEM_NAME AS 'Dish Name',
    m.CATEGORY_ID AS 'Category',
    c.CATEGORY_NAME AS 'Category Name',
    SUM(ti.QUANTITY) AS 'Total Quantity Ordered',
    COUNT(DISTINCT ti.TICKET_ID) AS 'Number of Orders'
FROM TICKET_ITEM ti
JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
JOIN CATEGORY c ON m.CATEGORY_ID = c.CATEGORY_ID
GROUP BY m.MENU_ITEM_ID, m.MENU_ITEM_NAME, m.CATEGORY_ID, c.CATEGORY_NAME
ORDER BY SUM(ti.QUANTITY) DESC
LIMIT 3;

-- Expected Result:
-- 1. Classic Burger (most ordered)
-- 2. French Fries (second most)
-- 3. Coca-Cola (third most)


-- ============================================================
-- Q2: Revenue per Type of Credit Card vs Cash
-- ============================================================
-- Business Question: How much revenue does each payment method
-- (Cash, Visa, MasterCard, Amex) generate?
--
-- Approach:
-- - Join PAYMENT with PAYMENT_TYPE and CARD_TYPE (left join for cash)
-- - For cash payments, use 'Cash' as the method
-- - For card payments, use the card type name
-- - Group by payment method
-- - Sum the payment amounts
-- - Order by revenue descending
-- ============================================================

SELECT 
    CASE 
        WHEN pt.PAYMENT_TYPE_NAME = 'Cash' THEN 'Cash'
        WHEN ct.CARD_TYPE_NAME IS NOT NULL THEN ct.CARD_TYPE_NAME
        ELSE 'Other'
    END AS 'Payment Method',
    COUNT(p.PAYMENT_ID) AS 'Number of Transactions',
    SUM(p.AMOUNT) AS 'Total Revenue',
    ROUND(AVG(p.AMOUNT), 2) AS 'Average Transaction Amount'
FROM PAYMENT p
JOIN PAYMENT_TYPE pt ON p.PAYMENT_TYPE_ID = pt.PAYMENT_TYPE_ID
LEFT JOIN CARD_TYPE ct ON p.CARD_TYPE_ID = ct.CARD_TYPE_ID
GROUP BY 
    CASE 
        WHEN pt.PAYMENT_TYPE_NAME = 'Cash' THEN 'Cash'
        WHEN ct.CARD_TYPE_NAME IS NOT NULL THEN ct.CARD_TYPE_NAME
        ELSE 'Other'
    END
ORDER BY SUM(p.AMOUNT) DESC;

-- Expected Result: Breakdown showing Visa with highest revenue,
-- followed by MasterCard, Cash, then Amex


-- ============================================================
-- Q3: Average Amount Spent per Purchase
-- ============================================================
-- Business Question: What is the average ticket value (average
-- amount customers spend per order)?
--
-- Approach:
-- - Use TICKET table
-- - Calculate AVG of TOTAL_ORDER column
-- - Also show related statistics (min, max, median approximation)
-- ============================================================

SELECT 
    COUNT(t.TICKET_ID) AS 'Total Number of Tickets',
    ROUND(MIN(t.TOTAL_ORDER), 2) AS 'Minimum Ticket Amount',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Ticket Amount',
    ROUND(MAX(t.TOTAL_ORDER), 2) AS 'Maximum Ticket Amount',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED';

-- Alternative view: Average per order type (3NF compliant)
SELECT 
    ot.ORDER_TYPE_NAME AS 'Order Type',
    COUNT(t.TICKET_ID) AS 'Number of Orders',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Ticket Amount',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
JOIN ORDER_TYPE ot ON t.ORDER_TYPE_ID = ot.ORDER_TYPE_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY ot.ORDER_TYPE_ID, ot.ORDER_TYPE_NAME
ORDER BY AVG(t.TOTAL_ORDER) DESC;


-- ============================================================
-- Q4: Revenue & Profit for Last 12 Months (Line Graph Data)
-- ============================================================
-- Business Question: Show monthly revenue and profit trends
-- for the last 12 months to visualize business performance.
--
-- Approach:
-- - Join TICKET with TICKET_ITEM and PRICE
-- - Calculate revenue from ticket totals
-- - Calculate profit as (sale_price - cost) * quantity per item
-- - Group by year and month
-- - Filter to last 12 months
-- - Order chronologically
-- ============================================================

SELECT 
    DATE_FORMAT(t.TICKET_DATE, '%Y-%m') AS 'Month',
    YEAR(t.TICKET_DATE) AS 'Year',
    MONTH(t.TICKET_DATE) AS 'Month_Number',
    COUNT(DISTINCT t.TICKET_ID) AS 'Number of Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Revenue',
    ROUND(SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)), 2) AS 'Gross Profit',
    ROUND(
        (SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)) / SUM(t.TOTAL_ORDER)) * 100, 
        2
    ) AS 'Profit Margin %'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
JOIN TICKET_ITEM ti ON t.TICKET_ID = ti.TICKET_ID
JOIN PRICE pr ON ti.PRICE_ID = pr.PRICE_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
    AND t.TICKET_DATE >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
GROUP BY 
    DATE_FORMAT(t.TICKET_DATE, '%Y-%m'),
    YEAR(t.TICKET_DATE),
    MONTH(t.TICKET_DATE)
ORDER BY 
    YEAR(t.TICKET_DATE),
    MONTH(t.TICKET_DATE);

-- This query returns data suitable for a line chart with:
-- X-axis: Month
-- Y-axis (line 1): Revenue
-- Y-axis (line 2): Profit


-- ============================================================
-- Q5: Custom Question - Which ZIP Code Generates Highest Revenue?
-- ============================================================
-- Business Question: Which geographic area (by ZIP code) brings
-- in the most revenue? This helps identify high-value markets
-- for potential expansion or targeted marketing.
--
-- Approach:
-- - Join TICKET with CUSTOMER and ZIPCODE
-- - Group by ZIP code
-- - Sum revenue per ZIP
-- - Calculate average ticket value per ZIP
-- - Order by total revenue descending
-- ============================================================

SELECT 
    z.ZIPCODE AS 'ZIP Code',
    z.CITY AS 'City',
    z.STATE_CODE AS 'State',
    COUNT(DISTINCT c.CUSTOMER_ID) AS 'Number of Customers',
    COUNT(DISTINCT t.TICKET_ID) AS 'Total Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Order Value',
    ROUND(SUM(t.TOTAL_ORDER) / COUNT(DISTINCT c.CUSTOMER_ID), 2) AS 'Revenue per Customer'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
JOIN CUSTOMER c ON t.CUSTOMER_ID = c.CUSTOMER_ID
JOIN ZIPCODE z ON c.ZIPCODE_ID = z.ZIPCODE_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY z.ZIPCODE_ID, z.ZIPCODE, z.CITY, z.STATE_CODE
ORDER BY SUM(t.TOTAL_ORDER) DESC;

-- Expected Result: Beverly Hills area (90210, 90211) likely has
-- highest revenue due to higher average order values


-- ============================================================
-- BONUS ANALYTICAL QUERIES (For Deeper Insights)
-- ============================================================

-- Bonus 1: Most Profitable Menu Items
-- Shows which dishes generate the most profit
SELECT 
    m.MENU_ITEM_NAME AS 'Menu Item',
    c.CATEGORY_NAME AS 'Category',
    COUNT(ti.TICKET_ID) AS 'Times Ordered',
    SUM(ti.QUANTITY) AS 'Total Quantity',
    ROUND(AVG(pr.COST), 2) AS 'Avg Cost',
    ROUND(AVG(pr.SALE_PRICE), 2) AS 'Avg Sale Price',
    ROUND(SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)), 2) AS 'Total Profit',
    ROUND(AVG((pr.SALE_PRICE - pr.COST) / pr.SALE_PRICE) * 100, 2) AS 'Profit Margin %'
FROM TICKET_ITEM ti
JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
JOIN CATEGORY c ON m.CATEGORY_ID = c.CATEGORY_ID
JOIN PRICE pr ON ti.PRICE_ID = pr.PRICE_ID
GROUP BY m.MENU_ITEM_ID, m.MENU_ITEM_NAME, c.CATEGORY_NAME
ORDER BY SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)) DESC
LIMIT 10;


-- Bonus 2: Store Performance Comparison (3NF compliant)
-- Compares revenue and order volume across different stores
SELECT 
    s.STORE_NAME AS 'Store',
    s.STORE_NUMBER AS 'Store Number',
    z.CITY AS 'City',
    COUNT(DISTINCT t.TICKET_ID) AS 'Total Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Order Value',
    ROUND(SUM(t.TOTAL_ORDER) / COUNT(DISTINCT t.TICKET_ID), 2) AS 'Revenue per Order'
FROM STORE s
JOIN ZIPCODE z ON s.ZIPCODE_ID = z.ZIPCODE_ID
JOIN TICKET t ON s.STORE_ID = t.STORE_ID
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY s.STORE_ID, s.STORE_NAME, s.STORE_NUMBER, z.CITY
ORDER BY SUM(t.TOTAL_ORDER) DESC;


-- Bonus 3: Peak Hours Analysis (3NF compliant)
-- Shows which hours of the day generate most revenue
SELECT 
    HOUR(t.TICKET_DATE) AS 'Hour of Day',
    COUNT(t.TICKET_ID) AS 'Number of Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Order Value'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY HOUR(t.TICKET_DATE)
ORDER BY HOUR(t.TICKET_DATE);


-- Bonus 4: Customer Loyalty Analysis (3NF compliant)
-- Identifies repeat customers and their lifetime value
SELECT 
    c.CUSTOMER_ID,
    CONCAT(c.FIRST_NAME, ' ', c.LAST_NAME) AS 'Customer Name',
    c.EMAIL,
    COUNT(DISTINCT t.TICKET_ID) AS 'Total Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Lifetime Value',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Average Order Value',
    MIN(t.TICKET_DATE) AS 'First Order Date',
    MAX(t.TICKET_DATE) AS 'Last Order Date'
FROM CUSTOMER c
JOIN TICKET t ON c.CUSTOMER_ID = t.CUSTOMER_ID
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY c.CUSTOMER_ID, c.FIRST_NAME, c.LAST_NAME, c.EMAIL
HAVING COUNT(DISTINCT t.TICKET_ID) > 5  -- Frequent customers
ORDER BY SUM(t.TOTAL_ORDER) DESC
LIMIT 10;


-- Bonus 5: Category Performance Analysis
-- Shows which menu categories generate most revenue
SELECT 
    c.CATEGORY_NAME AS 'Category',
    COUNT(DISTINCT ti.TICKET_ID) AS 'Number of Orders',
    SUM(ti.QUANTITY) AS 'Total Items Sold',
    ROUND(SUM(ti.LINE_TOTAL), 2) AS 'Total Revenue',
    ROUND(AVG(ti.UNIT_PRICE), 2) AS 'Average Item Price',
    ROUND(SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)), 2) AS 'Total Profit'
FROM TICKET_ITEM ti
JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
JOIN CATEGORY c ON m.CATEGORY_ID = c.CATEGORY_ID
JOIN PRICE pr ON ti.PRICE_ID = pr.PRICE_ID
GROUP BY c.CATEGORY_ID, c.CATEGORY_NAME
ORDER BY SUM(ti.LINE_TOTAL) DESC;

-- ============================================================
-- END OF QUERIES
-- ============================================================

