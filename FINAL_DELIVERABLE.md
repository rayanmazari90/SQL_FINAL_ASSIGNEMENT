# Fast-Food Restaurant Operational Database

## SQL-Based Data Architectures - Final Project

---

**Course:** SQL-Based Data Architectures  
**Database Name:** FASTFOOD_OP  
**Submission Date:** December 16, 2025  
**Group:** 3

### Team Members

| Name |
|------|
| Rayane Boumediene Mazari |
| Blanca Múgica Álvarez-Garcillán |
| Fouad Al Khadra |
| Maria da Luz Piriquito Fortunas da Cruz |
| Diego Alfaro Gomez |

---

# Table of Contents

1. [Entity Relationship Diagram (ERD)](#1-entity-relationship-diagram-erd)
2. [DDL - Data Definition Language](#2-ddl---data-definition-language)
3. [DML - Data Manipulation Language](#3-dml---data-manipulation-language)
4. [Model Explanation](#4-model-explanation)
5. [SQL Queries and Answers](#5-sql-queries-and-answers)
6. [Bonus: Web Platform](#6-bonus-web-platform)
7. [Bonus: Additional Analysis](#7-bonus-additional-analysis)

---

# 1. Entity Relationship Diagram (ERD)

## 1.1 MySQL Workbench File (Mandatory)

**File:** `fastfood_op.mwb`

**Download Link:** [fastfood_op.mwb on Google Drive](https://drive.google.com/file/d/1tv6eUY0n9bjxWdmeRdrdl8C0wonqiQV8/view?usp=sharing)

✅ ERD file created via MySQL Workbench Reverse Engineering with all 15 tables and relationships.

---

## 1.2 Database Schema Overview

Our database consists of **15 tables** organized into 5 categories:

### Lookup Tables (7 tables)
| Table | Purpose | Rows |
|-------|---------|------|
| CURRENCY | Currency types (USD, EUR, CAD) | 3 |
| PAYMENT_TYPE | Payment methods (Cash, Credit Card) | 3 |
| CARD_TYPE | Card brands (Visa, MasterCard, Amex, Discover) | 4 |
| CATEGORY | Menu categories (Burgers, Sides, Drinks, etc.) | 6 |
| ORDER_TYPE | Order types (DINE_IN, TAKEOUT, DELIVERY) | 3 |
| ORDER_STATUS | Order status (PENDING, COMPLETED, CANCELLED) | 3 |
| PAYMENT_STATUS | Payment status (APPROVED, DECLINED, PENDING) | 3 |

### Geographic Data (1 table)
| Table | Purpose | Rows |
|-------|---------|------|
| ZIPCODE | ZIP codes with city and state | 10 |

### Entity Tables (2 tables)
| Table | Purpose | Rows |
|-------|---------|------|
| STORE | Restaurant locations | 5 |
| CUSTOMER | Customer records | 14 |

### Product Tables (2 tables)
| Table | Purpose | Rows |
|-------|---------|------|
| MENU_ITEM | Food and drink items | 22 |
| PRICE | Pricing with cost and sale price | 22 |

### Transaction Tables (3 tables)
| Table | Purpose | Rows |
|-------|---------|------|
| TICKET | Orders/purchases | 81 |
| TICKET_ITEM | Line items per order | 280+ |
| PAYMENT | Payment transactions | 81 |

---

## 1.4 Relationships (18 Foreign Keys)

| # | Parent Table | Child Table | FK Column | Cardinality |
|---|--------------|-------------|-----------|-------------|
| 1 | CURRENCY | PRICE | CURRENCY_ID | 1:N |
| 2 | CURRENCY | TICKET | CURRENCY_ID | 1:N |
| 3 | CURRENCY | PAYMENT | CURRENCY_ID | 1:N |
| 4 | PAYMENT_TYPE | PAYMENT | PAYMENT_TYPE_ID | 1:N |
| 5 | CARD_TYPE | PAYMENT | CARD_TYPE_ID | 1:N |
| 6 | PAYMENT_STATUS | PAYMENT | PAYMENT_STATUS_ID | 1:N |
| 7 | CATEGORY | MENU_ITEM | CATEGORY_ID | 1:N |
| 8 | ORDER_TYPE | TICKET | ORDER_TYPE_ID | 1:N |
| 9 | ORDER_STATUS | TICKET | ORDER_STATUS_ID | 1:N |
| 10 | ZIPCODE | STORE | ZIPCODE_ID | 1:N |
| 11 | ZIPCODE | CUSTOMER | ZIPCODE_ID | 1:N |
| 12 | STORE | TICKET | STORE_ID | 1:N |
| 13 | CUSTOMER | TICKET | CUSTOMER_ID | 1:N |
| 14 | MENU_ITEM | PRICE | MENU_ITEM_ID | 1:N |
| 15 | MENU_ITEM | TICKET_ITEM | MENU_ITEM_ID | 1:N |
| 16 | PRICE | TICKET_ITEM | PRICE_ID | 1:N |
| 17 | TICKET | TICKET_ITEM | TICKET_ID | 1:N |
| 18 | TICKET | PAYMENT | TICKET_ID | 1:N |

---

# 2. DDL - Data Definition Language

**Full DDL File:** `ddl_3nf_compliant.sql`

Below are the CREATE TABLE statements for all 15 tables:

## 2.1 Lookup Tables

### CURRENCY
```sql
CREATE TABLE CURRENCY (
    CURRENCY_ID INT NOT NULL AUTO_INCREMENT,
    CURRENCY_CODE CHAR(3) NOT NULL,
    CURRENCY_NAME VARCHAR(50) NOT NULL,
    SYMBOL VARCHAR(5) NOT NULL,
    PRIMARY KEY (CURRENCY_ID),
    UNIQUE KEY UK_CURRENCY_CODE (CURRENCY_CODE)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Currency types (USD, EUR, etc.)';
```

### PAYMENT_TYPE
```sql
CREATE TABLE PAYMENT_TYPE (
    PAYMENT_TYPE_ID INT NOT NULL AUTO_INCREMENT,
    PAYMENT_TYPE_NAME VARCHAR(50) NOT NULL,
    PAYMENT_TYPE_DESC VARCHAR(200),
    PRIMARY KEY (PAYMENT_TYPE_ID),
    UNIQUE KEY UK_PAYMENT_TYPE_NAME (PAYMENT_TYPE_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Payment types: Cash, Credit Card, etc.';
```

### CARD_TYPE
```sql
CREATE TABLE CARD_TYPE (
    CARD_TYPE_ID INT NOT NULL AUTO_INCREMENT,
    CARD_TYPE_NAME VARCHAR(50) NOT NULL,
    CARD_TYPE_CODE VARCHAR(10),
    PRIMARY KEY (CARD_TYPE_ID),
    UNIQUE KEY UK_CARD_TYPE_NAME (CARD_TYPE_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Credit card types: Visa, MasterCard, Amex, etc.';
```

### CATEGORY
```sql
CREATE TABLE CATEGORY (
    CATEGORY_ID INT NOT NULL AUTO_INCREMENT,
    CATEGORY_NAME VARCHAR(100) NOT NULL,
    CATEGORY_DESC VARCHAR(255),
    DISPLAY_ORDER INT,
    PRIMARY KEY (CATEGORY_ID),
    UNIQUE KEY UK_CATEGORY_NAME (CATEGORY_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Menu item categories: Burgers, Sides, Drinks, Desserts, etc.';
```

### ORDER_TYPE (3NF - Normalized from TICKET)
```sql
CREATE TABLE ORDER_TYPE (
    ORDER_TYPE_ID INT NOT NULL AUTO_INCREMENT,
    ORDER_TYPE_NAME VARCHAR(50) NOT NULL,
    ORDER_TYPE_DESC VARCHAR(200),
    PRIMARY KEY (ORDER_TYPE_ID),
    UNIQUE KEY UK_ORDER_TYPE_NAME (ORDER_TYPE_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Order types: DINE_IN, TAKEOUT, DELIVERY - 3NF lookup table';
```

### ORDER_STATUS (3NF - Normalized from TICKET)
```sql
CREATE TABLE ORDER_STATUS (
    ORDER_STATUS_ID INT NOT NULL AUTO_INCREMENT,
    ORDER_STATUS_NAME VARCHAR(50) NOT NULL,
    ORDER_STATUS_DESC VARCHAR(200),
    PRIMARY KEY (ORDER_STATUS_ID),
    UNIQUE KEY UK_ORDER_STATUS_NAME (ORDER_STATUS_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Order statuses: PENDING, COMPLETED, CANCELLED - 3NF lookup table';
```

### PAYMENT_STATUS (3NF - Normalized from PAYMENT)
```sql
CREATE TABLE PAYMENT_STATUS (
    PAYMENT_STATUS_ID INT NOT NULL AUTO_INCREMENT,
    PAYMENT_STATUS_NAME VARCHAR(50) NOT NULL,
    PAYMENT_STATUS_DESC VARCHAR(200),
    PRIMARY KEY (PAYMENT_STATUS_ID),
    UNIQUE KEY UK_PAYMENT_STATUS_NAME (PAYMENT_STATUS_NAME)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Payment statuses: APPROVED, DECLINED, PENDING - 3NF lookup table';
```

---

## 2.2 Geographic Data

### ZIPCODE
```sql
CREATE TABLE ZIPCODE (
    ZIPCODE_ID INT NOT NULL AUTO_INCREMENT,
    ZIPCODE VARCHAR(10) NOT NULL,
    CITY VARCHAR(100) NOT NULL,
    STATE_CODE CHAR(2),
    COUNTRY_CODE CHAR(2) DEFAULT 'US',
    PRIMARY KEY (ZIPCODE_ID),
    UNIQUE KEY UK_ZIPCODE (ZIPCODE, COUNTRY_CODE),
    INDEX IDX_CITY (CITY)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='ZIP/Postal codes for geographic analysis';
```

---

## 2.3 Entity Tables

### STORE
```sql
CREATE TABLE STORE (
    STORE_ID INT NOT NULL AUTO_INCREMENT,
    STORE_NAME VARCHAR(100) NOT NULL,
    STORE_NUMBER VARCHAR(20),
    ADDRESS_LINE1 VARCHAR(200),
    ADDRESS_LINE2 VARCHAR(200),
    ZIPCODE_ID INT NOT NULL,
    PHONE VARCHAR(20),
    OPEN_DATE DATE,
    IS_ACTIVE BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (STORE_ID),
    UNIQUE KEY UK_STORE_NUMBER (STORE_NUMBER),
    CONSTRAINT FK_STORE_ZIPCODE FOREIGN KEY (ZIPCODE_ID) 
        REFERENCES ZIPCODE(ZIPCODE_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Restaurant store locations';
```

### CUSTOMER
```sql
CREATE TABLE CUSTOMER (
    CUSTOMER_ID BIGINT NOT NULL AUTO_INCREMENT,
    FIRST_NAME VARCHAR(100),
    LAST_NAME VARCHAR(100),
    EMAIL VARCHAR(150),
    PHONE VARCHAR(20),
    ZIPCODE_ID INT,
    REGISTRATION_DATE DATE,
    PRIMARY KEY (CUSTOMER_ID),
    INDEX IDX_EMAIL (EMAIL),
    INDEX IDX_PHONE (PHONE),
    CONSTRAINT FK_CUSTOMER_ZIPCODE FOREIGN KEY (ZIPCODE_ID) 
        REFERENCES ZIPCODE(ZIPCODE_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Customer records';
```

---

## 2.4 Product Tables

### MENU_ITEM
```sql
CREATE TABLE MENU_ITEM (
    MENU_ITEM_ID BIGINT NOT NULL AUTO_INCREMENT,
    MENU_ITEM_NAME VARCHAR(200) NOT NULL,
    MENU_ITEM_DESC VARCHAR(500),
    CATEGORY_ID INT NOT NULL,
    SKU VARCHAR(50),
    IS_ACTIVE BOOLEAN DEFAULT TRUE,
    CREATED_DATE TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (MENU_ITEM_ID),
    UNIQUE KEY UK_SKU (SKU),
    INDEX IDX_MENU_ITEM_NAME (MENU_ITEM_NAME),
    CONSTRAINT FK_MENU_ITEM_CATEGORY FOREIGN KEY (CATEGORY_ID) 
        REFERENCES CATEGORY(CATEGORY_ID)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Menu items (dishes/products)';
```

### PRICE
```sql
CREATE TABLE PRICE (
    PRICE_ID BIGINT NOT NULL AUTO_INCREMENT,
    MENU_ITEM_ID BIGINT NOT NULL,
    COST DECIMAL(10,2) NOT NULL,
    SALE_PRICE DECIMAL(10,2) NOT NULL,
    TAX_RATE DECIMAL(5,4) DEFAULT 0.0000,
    PROMO_PRICE DECIMAL(10,2),
    CURRENCY_ID INT NOT NULL,
    EFFECTIVE_DATE DATE NOT NULL,
    END_DATE DATE,
    IS_CURRENT BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (PRICE_ID),
    INDEX IDX_MENU_ITEM_CURRENT (MENU_ITEM_ID, IS_CURRENT),
    INDEX IDX_EFFECTIVE_DATE (EFFECTIVE_DATE),
    CONSTRAINT FK_PRICE_MENU_ITEM FOREIGN KEY (MENU_ITEM_ID) 
        REFERENCES MENU_ITEM(MENU_ITEM_ID),
    CONSTRAINT FK_PRICE_CURRENCY FOREIGN KEY (CURRENCY_ID) 
        REFERENCES CURRENCY(CURRENCY_ID),
    CONSTRAINT CHK_COST_POSITIVE CHECK (COST >= 0),
    CONSTRAINT CHK_SALE_PRICE_POSITIVE CHECK (SALE_PRICE >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Menu item pricing (cost, sale price, taxes)';
```

---

## 2.5 Transaction Tables

### TICKET
```sql
CREATE TABLE TICKET (
    TICKET_ID BIGINT NOT NULL AUTO_INCREMENT,
    TICKET_NUMBER VARCHAR(50) NOT NULL,
    TICKET_DATE TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    STORE_ID INT NOT NULL,
    CUSTOMER_ID BIGINT,
    SUBTOTAL DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    TAX_AMOUNT DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    TOTAL_ORDER DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    CURRENCY_ID INT NOT NULL,
    ORDER_TYPE_ID INT NOT NULL,
    ORDER_STATUS_ID INT NOT NULL,
    PRIMARY KEY (TICKET_ID),
    UNIQUE KEY UK_TICKET_NUMBER (TICKET_NUMBER),
    INDEX IDX_TICKET_DATE (TICKET_DATE),
    INDEX IDX_CUSTOMER (CUSTOMER_ID),
    INDEX IDX_STORE (STORE_ID),
    CONSTRAINT FK_TICKET_STORE FOREIGN KEY (STORE_ID) 
        REFERENCES STORE(STORE_ID),
    CONSTRAINT FK_TICKET_CUSTOMER FOREIGN KEY (CUSTOMER_ID) 
        REFERENCES CUSTOMER(CUSTOMER_ID),
    CONSTRAINT FK_TICKET_CURRENCY FOREIGN KEY (CURRENCY_ID) 
        REFERENCES CURRENCY(CURRENCY_ID),
    CONSTRAINT FK_TICKET_ORDER_TYPE FOREIGN KEY (ORDER_TYPE_ID) 
        REFERENCES ORDER_TYPE(ORDER_TYPE_ID),
    CONSTRAINT FK_TICKET_ORDER_STATUS FOREIGN KEY (ORDER_STATUS_ID) 
        REFERENCES ORDER_STATUS(ORDER_STATUS_ID),
    CONSTRAINT CHK_TOTAL_POSITIVE CHECK (TOTAL_ORDER >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Ticket/Order records (3NF compliant)';
```

### TICKET_ITEM
```sql
CREATE TABLE TICKET_ITEM (
    TICKET_ID BIGINT NOT NULL,
    NUMSEQ INT NOT NULL,
    MENU_ITEM_ID BIGINT NOT NULL,
    PRICE_ID BIGINT NOT NULL,
    QUANTITY INT NOT NULL DEFAULT 1,
    UNIT_PRICE DECIMAL(10,2) NOT NULL,
    LINE_TOTAL DECIMAL(10,2) NOT NULL,
    NOTES VARCHAR(255),
    PRIMARY KEY (TICKET_ID, NUMSEQ),
    INDEX IDX_MENU_ITEM (MENU_ITEM_ID),
    CONSTRAINT FK_TICKET_ITEM_TICKET FOREIGN KEY (TICKET_ID) 
        REFERENCES TICKET(TICKET_ID),
    CONSTRAINT FK_TICKET_ITEM_MENU_ITEM FOREIGN KEY (MENU_ITEM_ID) 
        REFERENCES MENU_ITEM(MENU_ITEM_ID),
    CONSTRAINT FK_TICKET_ITEM_PRICE FOREIGN KEY (PRICE_ID) 
        REFERENCES PRICE(PRICE_ID),
    CONSTRAINT CHK_QUANTITY_POSITIVE CHECK (QUANTITY > 0),
    CONSTRAINT CHK_LINE_TOTAL_POSITIVE CHECK (LINE_TOTAL >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Line items for each ticket (dishes ordered)';
```

### PAYMENT
```sql
CREATE TABLE PAYMENT (
    PAYMENT_ID BIGINT NOT NULL AUTO_INCREMENT,
    TICKET_ID BIGINT NOT NULL,
    PAYMENT_TYPE_ID INT NOT NULL,
    CARD_TYPE_ID INT,
    AMOUNT DECIMAL(10,2) NOT NULL,
    CURRENCY_ID INT NOT NULL,
    PAYMENT_DATE TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CARD_LAST_FOUR VARCHAR(4),
    AUTHORIZATION_CODE VARCHAR(50),
    PAYMENT_STATUS_ID INT NOT NULL,
    PRIMARY KEY (PAYMENT_ID),
    INDEX IDX_TICKET (TICKET_ID),
    INDEX IDX_PAYMENT_DATE (PAYMENT_DATE),
    CONSTRAINT FK_PAYMENT_TICKET FOREIGN KEY (TICKET_ID) 
        REFERENCES TICKET(TICKET_ID),
    CONSTRAINT FK_PAYMENT_TYPE FOREIGN KEY (PAYMENT_TYPE_ID) 
        REFERENCES PAYMENT_TYPE(PAYMENT_TYPE_ID),
    CONSTRAINT FK_PAYMENT_CARD_TYPE FOREIGN KEY (CARD_TYPE_ID) 
        REFERENCES CARD_TYPE(CARD_TYPE_ID),
    CONSTRAINT FK_PAYMENT_CURRENCY FOREIGN KEY (CURRENCY_ID) 
        REFERENCES CURRENCY(CURRENCY_ID),
    CONSTRAINT FK_PAYMENT_STATUS FOREIGN KEY (PAYMENT_STATUS_ID) 
        REFERENCES PAYMENT_STATUS(PAYMENT_STATUS_ID),
    CONSTRAINT CHK_AMOUNT_POSITIVE CHECK (AMOUNT >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Payment transactions (3NF compliant)';
```

---

# 3. DML - Data Manipulation Language

**Full DML File:** `dml_3nf_compliant.sql`

Below are sample INSERT statements for all 15 tables:

## 3.1 Lookup Tables

### CURRENCY (3 rows)
```sql
INSERT INTO CURRENCY (CURRENCY_CODE, CURRENCY_NAME, SYMBOL) VALUES
('USD', 'US Dollar', '$'),
('EUR', 'Euro', '€'),
('CAD', 'Canadian Dollar', 'C$');
```

### PAYMENT_TYPE (3 rows)
```sql
INSERT INTO PAYMENT_TYPE (PAYMENT_TYPE_NAME, PAYMENT_TYPE_DESC) VALUES
('Cash', 'Cash payment'),
('Credit Card', 'Credit/Debit card payment'),
('Digital Wallet', 'Mobile payment wallet');
```

### CARD_TYPE (4 rows)
```sql
INSERT INTO CARD_TYPE (CARD_TYPE_NAME, CARD_TYPE_CODE) VALUES
('Visa', 'VISA'),
('MasterCard', 'MC'),
('American Express', 'AMEX'),
('Discover', 'DISC');
```

### CATEGORY (6 rows)
```sql
INSERT INTO CATEGORY (CATEGORY_NAME, CATEGORY_DESC, DISPLAY_ORDER) VALUES
('Burgers', 'Burgers and sandwiches', 1),
('Sides', 'Side dishes and appetizers', 2),
('Drinks', 'Beverages', 3),
('Desserts', 'Sweet treats', 4),
('Breakfast', 'Breakfast items', 5),
('Salads', 'Fresh salads', 6);
```

### ORDER_TYPE (3 rows) - 3NF Normalized
```sql
INSERT INTO ORDER_TYPE (ORDER_TYPE_NAME, ORDER_TYPE_DESC) VALUES
('DINE_IN', 'Customer eats at the restaurant'),
('TAKEOUT', 'Customer takes food to go'),
('DELIVERY', 'Food is delivered to customer');
```

### ORDER_STATUS (3 rows) - 3NF Normalized
```sql
INSERT INTO ORDER_STATUS (ORDER_STATUS_NAME, ORDER_STATUS_DESC) VALUES
('PENDING', 'Order is being prepared'),
('COMPLETED', 'Order has been fulfilled'),
('CANCELLED', 'Order was cancelled');
```

### PAYMENT_STATUS (3 rows) - 3NF Normalized
```sql
INSERT INTO PAYMENT_STATUS (PAYMENT_STATUS_NAME, PAYMENT_STATUS_DESC) VALUES
('APPROVED', 'Payment was approved'),
('DECLINED', 'Payment was declined'),
('PENDING', 'Payment is being processed');
```

---

## 3.2 Geographic Data

### ZIPCODE (10 rows)
```sql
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
```

---

## 3.3 Entity Tables

### STORE (5 rows)
```sql
INSERT INTO STORE (STORE_NAME, STORE_NUMBER, ADDRESS_LINE1, ZIPCODE_ID, PHONE, OPEN_DATE, IS_ACTIVE) VALUES
('Fast Bites Manhattan', 'FB001', '123 Broadway', 1, '212-555-0001', '2020-01-15', TRUE),
('Fast Bites Manhattan East', 'FB002', '456 5th Avenue', 2, '212-555-0002', '2020-03-20', TRUE),
('Fast Bites Beverly Hills', 'FB003', '789 Rodeo Drive', 3, '310-555-0003', '2020-06-10', TRUE),
('Fast Bites Chicago Loop', 'FB004', '321 Michigan Ave', 5, '312-555-0004', '2021-01-05', TRUE),
('Fast Bites Houston Downtown', 'FB005', '654 Main Street', 7, '713-555-0005', '2021-04-15', TRUE);
```

### CUSTOMER (14 rows - sample shown)
```sql
INSERT INTO CUSTOMER (FIRST_NAME, LAST_NAME, EMAIL, PHONE, ZIPCODE_ID, REGISTRATION_DATE) VALUES
('John', 'Smith', 'john.smith@email.com', '212-555-1001', 1, '2022-01-10'),
('Emma', 'Johnson', 'emma.j@email.com', '212-555-1002', 1, '2022-02-15'),
('Michael', 'Brown', 'mbrown@email.com', '212-555-1003', 2, '2022-03-20'),
('Sarah', 'Davis', 'sdavis@email.com', '212-555-1004', 2, '2022-04-12'),
('David', 'Wilson', 'dwilson@email.com', '310-555-2001', 3, '2022-01-20'),
('Jennifer', 'Martinez', 'jmartinez@email.com', '310-555-2002', 3, '2022-02-25'),
('Robert', 'Anderson', 'randerson@email.com', '310-555-2003', 4, '2022-03-15'),
('Lisa', 'Taylor', 'ltaylor@email.com', '312-555-3001', 5, '2022-05-10'),
('James', 'Thomas', 'jthomas@email.com', '312-555-3002', 6, '2022-06-15'),
('Mary', 'Jackson', 'mjackson@email.com', '713-555-4001', 7, '2022-07-20'),
('Patricia', 'White', 'pwhite@email.com', '305-555-5001', 8, '2022-08-10'),
('Christopher', 'Harris', 'charris@email.com', '617-555-6001', 9, '2022-09-15'),
('Amanda', 'Clark', 'aclark@email.com', '206-555-7001', 10, '2022-10-20'),
('Guest', 'Customer', NULL, NULL, NULL, '2022-01-01');
```

---

## 3.4 Product Tables

### MENU_ITEM (22 rows - sample shown)
```sql
INSERT INTO MENU_ITEM (MENU_ITEM_NAME, MENU_ITEM_DESC, CATEGORY_ID, SKU, IS_ACTIVE) VALUES
-- Burgers
('Classic Burger', 'Beef patty with lettuce, tomato, and special sauce', 1, 'BRG-001', TRUE),
('Cheeseburger', 'Classic burger with cheddar cheese', 1, 'BRG-002', TRUE),
('Double Burger', 'Two beef patties with all the fixings', 1, 'BRG-003', TRUE),
('Chicken Burger', 'Grilled chicken breast sandwich', 1, 'BRG-004', TRUE),
('Veggie Burger', 'Plant-based patty', 1, 'BRG-005', TRUE),
-- Sides
('French Fries', 'Crispy golden fries', 2, 'SID-001', TRUE),
('Onion Rings', 'Battered and fried onion rings', 2, 'SID-002', TRUE),
('Chicken Nuggets', '6-piece chicken nuggets', 2, 'SID-003', TRUE),
('Mozzarella Sticks', '4-piece mozzarella sticks', 2, 'SID-004', TRUE),
-- Drinks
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
```

### PRICE (22 rows - sample shown)
```sql
SET @usd_id = 1;

INSERT INTO PRICE (MENU_ITEM_ID, COST, SALE_PRICE, TAX_RATE, CURRENCY_ID, EFFECTIVE_DATE, IS_CURRENT) VALUES
-- Burgers (good profit margins)
(1, 3.00, 8.99, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Classic Burger
(2, 3.25, 9.49, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Cheeseburger
(3, 5.00, 12.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Double Burger
(4, 3.50, 9.99, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Chicken Burger
(5, 3.80, 10.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Veggie Burger
-- Sides
(6, 0.80, 3.49, 0.0800, @usd_id, '2023-01-01', TRUE),   -- French Fries
(7, 1.20, 4.49, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Onion Rings
(8, 2.00, 5.99, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Chicken Nuggets
(9, 1.50, 4.99, 0.0800, @usd_id, '2023-01-01', TRUE),   -- Mozzarella Sticks
-- Drinks (highest margin items)
(10, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Coca-Cola
(11, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Diet Coke
(12, 0.30, 2.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Sprite
(13, 0.80, 3.49, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Orange Juice
(14, 0.40, 2.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Coffee
(15, 1.50, 4.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Milkshake
-- Desserts
(16, 0.90, 2.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Apple Pie
(17, 1.20, 3.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Ice Cream Sundae
(18, 0.50, 1.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Cookie
-- Breakfast
(19, 2.50, 6.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Breakfast Burrito
(20, 1.80, 5.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Pancakes
-- Salads
(21, 2.00, 7.99, 0.0800, @usd_id, '2023-01-01', TRUE),  -- Caesar Salad
(22, 1.50, 6.99, 0.0800, @usd_id, '2023-01-01', TRUE);  -- Garden Salad
```

---

## 3.5 Transaction Tables

### TICKET (81 rows - sample shown)
```sql
-- Using FK IDs for 3NF compliance
SET @dine_in_id = 1;
SET @takeout_id = 2;
SET @completed_id = 2;
SET @usd_id = 1;

INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE_ID, ORDER_STATUS_ID) VALUES
-- December 2023
('TKT-2023-12-001', '2023-12-01 12:30:00', 1, 1, 15.47, 1.24, 16.71, @usd_id, @dine_in_id, @completed_id),
('TKT-2023-12-002', '2023-12-02 13:15:00', 1, 2, 12.48, 1.00, 13.48, @usd_id, @takeout_id, @completed_id),
('TKT-2023-12-003', '2023-12-05 18:45:00', 2, 3, 23.96, 1.92, 25.88, @usd_id, @dine_in_id, @completed_id),
('TKT-2023-12-004', '2023-12-08 11:20:00', 3, 5, 35.92, 2.87, 38.79, @usd_id, @dine_in_id, @completed_id),
('TKT-2023-12-005', '2023-12-10 19:30:00', 1, 1, 18.47, 1.48, 19.95, @usd_id, @takeout_id, @completed_id);
-- ... (81 total tickets spanning 12 months)
-- Full data in dml_3nf_compliant.sql
```

### TICKET_ITEM (280+ rows - sample shown)
```sql
INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) VALUES
-- Ticket 1 items
(1, 1, 1, 1, 1, 8.99, 8.99),   -- Classic Burger
(1, 2, 6, 6, 1, 3.49, 3.49),   -- Fries
(1, 3, 10, 10, 1, 2.49, 2.49), -- Coke
-- Ticket 2 items
(2, 1, 2, 2, 1, 9.49, 9.49),   -- Cheeseburger
(2, 2, 10, 10, 1, 2.49, 2.49), -- Coke
-- Ticket 3 items
(3, 1, 1, 1, 2, 8.99, 17.98),  -- Classic Burger x2
(3, 2, 6, 6, 2, 3.49, 6.98);   -- Fries x2
-- ... (280+ total line items)
-- Full data in dml_3nf_compliant.sql
```

### PAYMENT (81 rows - sample shown)
```sql
SET @cash_type = 1;
SET @card_type = 2;
SET @visa_id = 1;
SET @mc_id = 2;
SET @amex_id = 3;
SET @approved_id = 1;
SET @usd_id = 1;

INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS_ID) VALUES
(1, @card_type, @visa_id, 16.71, @usd_id, '4321', 'AUTH-001', @approved_id),
(2, @cash_type, NULL, 13.48, @usd_id, NULL, NULL, @approved_id),
(3, @card_type, @mc_id, 25.88, @usd_id, '5678', 'AUTH-002', @approved_id),
(4, @card_type, @amex_id, 38.79, @usd_id, '9012', 'AUTH-003', @approved_id),
(5, @card_type, @visa_id, 19.95, @usd_id, '3456', 'AUTH-004', @approved_id);
-- ... (81 total payments)
-- Full data in dml_3nf_compliant.sql
```

---

# 4. Model Explanation

## 4.1 Normalization Analysis

Our database is **100% Third Normal Form (3NF) Compliant**.

### First Normal Form (1NF) ✓

| Requirement | Implementation |
|-------------|----------------|
| Atomic values | All columns contain single, indivisible values |
| Primary keys | Every table has a defined primary key |
| No repeating groups | No arrays or comma-separated values |
| Unique column names | All column names are unique within tables |

**Example:** Customer names are split into `FIRST_NAME` and `LAST_NAME` (atomic), not stored as a single `FULL_NAME` field.

### Second Normal Form (2NF) ✓

| Requirement | Implementation |
|-------------|----------------|
| 1NF satisfied | Yes |
| No partial dependencies | All non-key attributes depend on the entire primary key |

**Example:** In `TICKET_ITEM` (composite PK: TICKET_ID + NUMSEQ), all attributes (QUANTITY, UNIT_PRICE, LINE_TOTAL) depend on both parts of the key, not just one.

### Third Normal Form (3NF) ✓

| Requirement | Implementation |
|-------------|----------------|
| 2NF satisfied | Yes |
| No transitive dependencies | All non-key attributes depend only on the primary key |

**3NF Improvements Made:**

We identified and eliminated 3 transitive dependencies:

| Original Table | Problem | Solution |
|----------------|---------|----------|
| TICKET | ORDER_TYPE stored as VARCHAR(20) | Created ORDER_TYPE lookup table |
| TICKET | STATUS stored as VARCHAR(20) | Created ORDER_STATUS lookup table |
| PAYMENT | PAYMENT_STATUS stored as VARCHAR(20) | Created PAYMENT_STATUS lookup table |

**Before (Violation):**
```
TICKET.ORDER_TYPE = 'DINE_IN' -- String value, transitive dependency
```

**After (3NF Compliant):**
```
TICKET.ORDER_TYPE_ID → ORDER_TYPE.ORDER_TYPE_ID → ORDER_TYPE_NAME
```

---

## 4.2 Design Decisions

### 1. Surrogate Keys
We use auto-increment surrogate keys (e.g., CUSTOMER_ID, TICKET_ID) because:
- Customers don't have a natural unique identifier
- Surrogate keys are more efficient for joins
- They remain stable even if business rules change

### 2. Composite Primary Key
`TICKET_ITEM` uses a composite PK (TICKET_ID, NUMSEQ) because:
- Each line item belongs to exactly one ticket
- NUMSEQ provides ordering within the ticket
- This follows the course methodology

### 3. Lookup Tables
All enumeration values are stored in separate tables:
- Ensures data consistency
- Allows adding new values without schema changes
- Enables storing additional metadata (descriptions)

### 4. Intentional Denormalization
Some calculated fields are stored for performance:

| Field | Reason |
|-------|--------|
| UNIT_PRICE in TICKET_ITEM | Preserves historical price at time of order |
| LINE_TOTAL in TICKET_ITEM | Avoids recalculation on every query |
| TOTAL_ORDER in TICKET | Performance optimization for reports |

---

## 4.3 Relationship Explanations

### One-to-Many (1:N) Relationships

All relationships in our schema are 1:N, enforced by foreign keys:

| Relationship | Business Rule |
|--------------|---------------|
| STORE → TICKET | One store processes many orders |
| CUSTOMER → TICKET | One customer can place many orders |
| TICKET → TICKET_ITEM | One order contains many line items |
| TICKET → PAYMENT | One order can have multiple payments (split pay) |
| MENU_ITEM → TICKET_ITEM | One menu item appears in many orders |
| CATEGORY → MENU_ITEM | One category contains many items |

---

# 5. SQL Queries and Answers

## Question 1: Customer's Top 3 Favorite Dishes

**Business Question:** What are the 3 most popular menu items by total quantity ordered?

### SQL Statement:
```sql
SELECT 
    m.MENU_ITEM_NAME AS 'Dish Name',
    c.CATEGORY_NAME AS 'Category',
    SUM(ti.QUANTITY) AS 'Total Ordered',
    COUNT(DISTINCT ti.TICKET_ID) AS 'Number of Orders'
FROM TICKET_ITEM ti
JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
JOIN CATEGORY c ON m.CATEGORY_ID = c.CATEGORY_ID
GROUP BY m.MENU_ITEM_ID, m.MENU_ITEM_NAME, c.CATEGORY_NAME
ORDER BY SUM(ti.QUANTITY) DESC
LIMIT 3;
```

### Output:

| Dish Name | Category | Total Ordered | Number of Orders |
|-----------|----------|---------------|------------------|
| French Fries | Sides | 105 | 77 |
| Coca-Cola | Drinks | 96 | 72 |
| Classic Burger | Burgers | 60 | 48 |

**Insight:** French Fries is the most popular item, ordered in 77 different transactions with 105 total units sold. This is typical for fast food - sides and drinks are frequently added to orders.

---

## Question 2: Revenue per Type of Credit Card vs Cash

**Business Question:** How much revenue does each payment method (Cash, Visa, MasterCard, Amex) generate?

### SQL Statement:
```sql
SELECT 
    CASE 
        WHEN pt.PAYMENT_TYPE_NAME = 'Cash' THEN 'Cash'
        WHEN ct.CARD_TYPE_NAME IS NOT NULL THEN ct.CARD_TYPE_NAME
        ELSE 'Other'
    END AS 'Payment Method',
    COUNT(p.PAYMENT_ID) AS 'Transactions',
    ROUND(SUM(p.AMOUNT), 2) AS 'Total Revenue',
    ROUND(AVG(p.AMOUNT), 2) AS 'Avg Transaction'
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
```

### Output:

| Payment Method | Transactions | Total Revenue | Avg Transaction |
|----------------|--------------|---------------|-----------------|
| Visa | 33 | $947.59 | $28.71 |
| MasterCard | 20 | $542.83 | $27.14 |
| American Express | 10 | $405.85 | $40.59 |
| Cash | 19 | $319.21 | $16.80 |

**Insight:** Credit cards dominate with 63 transactions ($1,896.27), while cash represents only 19 transactions ($319.21). American Express customers have the highest average transaction ($40.59), suggesting premium customers prefer this card.

---

## Question 3: Average Amount Spent per Purchase

**Business Question:** What is the average ticket value and related statistics?

### SQL Statement:
```sql
SELECT 
    COUNT(t.TICKET_ID) AS 'Total Tickets',
    ROUND(MIN(t.TOTAL_ORDER), 2) AS 'Min Amount',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Avg Amount',
    ROUND(MAX(t.TOTAL_ORDER), 2) AS 'Max Amount',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED';
```

### Output:

| Total Tickets | Min Amount | Avg Amount | Max Amount | Total Revenue |
|---------------|------------|------------|------------|---------------|
| 82 | $10.25 | $27.02 | $50.65 | $2,215.48 |

**Insight:** With 82 completed orders, the average ticket is $27.02. The range from $10.25 to $50.65 shows varied order sizes, from single items to family-style orders.

---

## Question 4: Revenue & Profit for Last 12 Months

**Business Question:** Show monthly revenue and profit trends for the last 12 months.

### SQL Statement:
```sql
SELECT 
    DATE_FORMAT(t.TICKET_DATE, '%Y-%m') AS 'Month',
    COUNT(DISTINCT t.TICKET_ID) AS 'Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Revenue',
    ROUND(SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)), 2) AS 'Profit',
    ROUND((SUM(ti.QUANTITY * (pr.SALE_PRICE - pr.COST)) / SUM(t.TOTAL_ORDER)) * 100, 2) AS 'Margin %'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
JOIN TICKET_ITEM ti ON t.TICKET_ID = ti.TICKET_ID
JOIN PRICE pr ON ti.PRICE_ID = pr.PRICE_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
    AND t.TICKET_DATE BETWEEN '2023-12-01' AND '2024-11-30'
GROUP BY DATE_FORMAT(t.TICKET_DATE, '%Y-%m')
ORDER BY DATE_FORMAT(t.TICKET_DATE, '%Y-%m');
```

### Output:

| Month | Orders | Revenue | Profit | Margin % |
|-------|--------|---------|--------|----------|
| 2023-12 | 5 | $305.07 | $75.07 | 24.61% |
| 2024-01 | 6 | $499.90 | $94.75 | 18.95% |
| 2024-02 | 7 | $836.18 | $140.56 | 16.81% |
| 2024-03 | 7 | $660.36 | $111.68 | 16.91% |
| 2024-04 | 7 | $758.93 | $124.83 | 16.45% |
| 2024-05 | 7 | $690.58 | $120.35 | 17.43% |
| 2024-06 | 7 | $762.73 | $132.10 | 17.32% |
| 2024-07 | 7 | $667.27 | $111.49 | 16.71% |
| 2024-08 | 7 | $738.39 | $124.81 | 16.90% |
| 2024-09 | 7 | $705.06 | $116.98 | 16.59% |
| 2024-10 | 7 | $809.45 | $133.18 | 16.45% |
| 2024-11 | 7 | $700.15 | $115.88 | 16.55% |

**Insight:** Revenue stabilized at 7 orders/month from February onwards. February had the highest revenue ($836.18). Profit margins average around 17%, consistent with typical fast-food industry benchmarks.

---

## Question 5: Which ZIP Code Generates Highest Revenue? (Custom Question)

**Business Question:** Which geographic area (by ZIP code) brings in the most revenue? This analysis helps identify high-value markets for expansion and targeted marketing.

### SQL Statement:
```sql
SELECT 
    z.ZIPCODE AS 'ZIP Code',
    z.CITY AS 'City',
    z.STATE_CODE AS 'State',
    COUNT(DISTINCT c.CUSTOMER_ID) AS 'Customers',
    COUNT(DISTINCT t.TICKET_ID) AS 'Orders',
    ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Revenue',
    ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Avg Order',
    ROUND(SUM(t.TOTAL_ORDER) / COUNT(DISTINCT c.CUSTOMER_ID), 2) AS 'Revenue/Customer'
FROM TICKET t
JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
JOIN CUSTOMER c ON t.CUSTOMER_ID = c.CUSTOMER_ID
JOIN ZIPCODE z ON c.ZIPCODE_ID = z.ZIPCODE_ID
WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
GROUP BY z.ZIPCODE_ID, z.ZIPCODE, z.CITY, z.STATE_CODE
ORDER BY SUM(t.TOTAL_ORDER) DESC;
```

### Output:

| ZIP Code | City | State | Customers | Orders | Revenue | Avg Order | Rev/Customer |
|----------|------|-------|-----------|--------|---------|-----------|--------------|
| 90210 | Beverly Hills | CA | 2 | 13 | $551.82 | $42.45 | $275.91 |
| 10002 | New York | NY | 2 | 23 | $503.59 | $21.90 | $251.80 |
| 10001 | New York | NY | 2 | 26 | $440.56 | $16.94 | $220.28 |
| 90211 | Beverly Hills | CA | 1 | 4 | $196.17 | $49.04 | $196.17 |
| 60601 | Chicago | IL | 1 | 6 | $184.35 | $30.73 | $184.35 |
| 60602 | Chicago | IL | 1 | 5 | $176.22 | $35.24 | $176.22 |
| 77001 | Houston | TX | 1 | 5 | $162.77 | $32.55 | $162.77 |

### Business Insight:
Beverly Hills ZIP codes (90210, 90211) have the **highest average order values** ($42.45 and $49.04), indicating premium customers. New York (10001, 10002) leads in **order volume** (49 total orders) but with lower ticket values. For expansion strategy: target Beverly Hills for premium offerings and New York for volume-driven promotions.

---

# 6. Bonus: Web Platform

We developed a full-stack web application to interact with the database in real-time.

## 6.1 Technology Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | Vue.js 3, Vite, Mermaid.js |
| **Backend** | Node.js, Express.js |
| **Database** | MySQL 8.0 |

## 6.2 Features

1. **Interactive ERD Visualization** - Dynamic database schema diagram
2. **Table Browser** - Browse all 15 tables with pagination
3. **Query Runner** - Execute Q1-Q5 with live results and charts
4. **Create Ticket (POS)** - Full order creation with transactions
5. **Analytics Dashboard** - Visual charts for business metrics
6. **SQL Log** - Real-time logging of all SQL statements

## 6.3 Screenshots

### ERD Visualization
![ERD Visualization](https://drive.google.com/uc?export=view&id=1TTFh_ICpmm7kAn1EHaecq7jKfMcREstT)

**View full image:** [ERD Visualization on Google Drive](https://drive.google.com/file/d/1TTFh_ICpmm7kAn1EHaecq7jKfMcREstT/view?usp=sharing)

### Table Browser
![Table Browser](https://drive.google.com/uc?export=view&id=16YCOTd0GwSzi0E7zsrYStZ9TR38rLwwP)

**View full image:** [Table Browser on Google Drive](https://drive.google.com/file/d/16YCOTd0GwSzi0E7zsrYStZ9TR38rLwwP/view?usp=sharing)

### Query Runner - Q1: Top 3 Favorite Dishes
![Q1 Results](https://drive.google.com/uc?export=view&id=1pWacpr6xEg4Few-2vAu7LykNw0eF3DIU)

**View full image:** [Q1 Top 3 Dishes on Google Drive](https://drive.google.com/file/d/1pWacpr6xEg4Few-2vAu7LykNw0eF3DIU/view?usp=sharing)

### Query Runner - Q2: Revenue by Payment Method
![Q2 Results](https://drive.google.com/uc?export=view&id=1f6BQezpKzUnCzqMQYXHaRC6n7kNuieyb)

**View full image:** [Q2 Payment Methods on Google Drive](https://drive.google.com/file/d/1f6BQezpKzUnCzqMQYXHaRC6n7kNuieyb/view?usp=sharing)

### Query Runner - Q3: Average Amount per Purchase
![Q3 Results](https://drive.google.com/uc?export=view&id=1oN6i5kdqxWXu11JHh-fQDfQQplt7CrkI)

**View full image:** [Q3 Average Purchase on Google Drive](https://drive.google.com/file/d/1oN6i5kdqxWXu11JHh-fQDfQQplt7CrkI/view?usp=sharing)

### Query Runner - Q4: Revenue & Profit Last 12 Months (with Chart)
![Q4 Results](https://drive.google.com/uc?export=view&id=1ObZstekThdV82UoF1DDHGAqeu3MvhJcS)

**View full image:** [Q4 Revenue & Profit Chart on Google Drive](https://drive.google.com/file/d/1ObZstekThdV82UoF1DDHGAqeu3MvhJcS/view?usp=sharing)

### Query Runner - Q5: Revenue by ZIP Code
![Q5 Results](https://drive.google.com/uc?export=view&id=1oNSHe7AbOvOErfi07WMMxj_fsLkfUU6F)

**View full image:** [Q5 ZIP Code Revenue on Google Drive](https://drive.google.com/file/d/1oNSHe7AbOvOErfi07WMMxj_fsLkfUU6F/view?usp=sharing)

## 6.4 How to Run

```bash
# Terminal 1: Start Backend
cd backend
npm install
npm start
# Server runs on http://localhost:3001

# Terminal 2: Start Frontend
cd frontend
npm install
npm run dev
# App runs on http://localhost:5173
```

---

# Appendix: Files Included

| File | Description | Download |
|------|-------------|----------|
| `fastfood_op.mwb` | MySQL Workbench ERD file | [Download](https://drive.google.com/file/d/1tv6eUY0n9bjxWdmeRdrdl8C0wonqiQV8/view?usp=sharing) |
| `ddl_3nf_compliant.sql` | Complete DDL for all 15 tables | [Download](https://drive.google.com/file/d/17rVkZXMFLmBZjZSol5gJqYn93uvFPDMk/view?usp=sharing) |
| `dml_3nf_compliant.sql` | Complete DML with sample data | [Download](https://drive.google.com/file/d/1cgEZmmqGeh2bPhsFCRX6qG7swwi2U-qB/view?usp=sharing) |
| `queries.sql` | All SQL queries (Q1-Q5 + bonus) | [Download](https://drive.google.com/file/d/1G70F_S5Fz7vh1nWeagOYXhweJ3Y910TE/view?usp=sharing) |
| `FINAL_DELIVERABLE.md` | This document | - |
| `/backend/` | Node.js API server source code | - |
| `/frontend/` | Vue.js web application source code | - |

---


**End of Document**
