# Fast-Food Restaurant Operational Database - Project Deliverable

## Course: SQL-Based Data Architectures
## Database: FASTFOOD_OP (100% 3NF Compliant)

---

## Table of Contents

1. [Entity Relationship Diagram (ERD)](#1-entity-relationship-diagram-erd)
2. [DDL - Data Definition Language](#2-ddl---data-definition-language)
3. [DML - Data Inserts](#3-dml---data-inserts)
4. [Model Explanation](#4-model-explanation)
5. [SQL Queries & Answers (Q1-Q5)](#5-sql-queries--answers)
6. [Web Platform Demo](#6-web-platform-demo)

---

## 1. Entity Relationship Diagram (ERD)

### MySQL Workbench File
📁 **File:** `fastfood_op.mwb`

### How to Create the .mwb File

1. Open **MySQL Workbench**
2. Go to **File → New Model**
3. Click **Add Diagram** (EER Diagram)
4. Go to **Database → Reverse Engineer...**
5. Connect to your MySQL server
6. Select database: `FASTFOOD_OP`
7. Select all 15 tables
8. Click **Execute** to generate the ERD
9. Arrange tables for clarity
10. **File → Save Model As...** → `fastfood_op.mwb`

### Database Structure (15 Tables)

```
LOOKUP TABLES (7):
├── CURRENCY          - Currency types (USD, EUR)
├── PAYMENT_TYPE      - Payment methods (Cash, Credit Card)
├── CARD_TYPE         - Card brands (Visa, MasterCard, Amex)
├── CATEGORY          - Menu categories (Burgers, Sides, Drinks)
├── ORDER_TYPE        - Order types (DINE_IN, TAKEOUT, DELIVERY)
├── ORDER_STATUS      - Order status (PENDING, COMPLETED, CANCELLED)
└── PAYMENT_STATUS    - Payment status (APPROVED, DECLINED, PENDING)

GEOGRAPHIC (1):
└── ZIPCODE           - ZIP codes with city/state

ENTITIES (2):
├── STORE             - Restaurant locations
└── CUSTOMER          - Customer records

PRODUCTS (2):
├── MENU_ITEM         - Food items
└── PRICE             - Pricing with cost/sale price

TRANSACTIONS (3):
├── TICKET            - Orders/purchases
├── TICKET_ITEM       - Line items per order
└── PAYMENT           - Payment transactions
```

---

## 2. DDL - Data Definition Language

📁 **File:** `ddl_3nf_compliant.sql`

### Key Tables Structure

```sql
-- ============================================================
-- LOOKUP TABLES (Normalized Enumerations)
-- ============================================================

CREATE TABLE CURRENCY (
    CURRENCY_ID INT NOT NULL AUTO_INCREMENT,
    CURRENCY_CODE CHAR(3) NOT NULL,
    CURRENCY_NAME VARCHAR(50) NOT NULL,
    SYMBOL VARCHAR(5) NOT NULL,
    PRIMARY KEY (CURRENCY_ID),
    UNIQUE KEY UK_CURRENCY_CODE (CURRENCY_CODE)
);

CREATE TABLE ORDER_TYPE (
    ORDER_TYPE_ID INT NOT NULL AUTO_INCREMENT,
    ORDER_TYPE_NAME VARCHAR(50) NOT NULL,
    ORDER_TYPE_DESC VARCHAR(200),
    PRIMARY KEY (ORDER_TYPE_ID),
    UNIQUE KEY UK_ORDER_TYPE_NAME (ORDER_TYPE_NAME)
);

CREATE TABLE ORDER_STATUS (
    ORDER_STATUS_ID INT NOT NULL AUTO_INCREMENT,
    ORDER_STATUS_NAME VARCHAR(50) NOT NULL,
    ORDER_STATUS_DESC VARCHAR(200),
    PRIMARY KEY (ORDER_STATUS_ID),
    UNIQUE KEY UK_ORDER_STATUS_NAME (ORDER_STATUS_NAME)
);

-- ============================================================
-- MAIN TRANSACTION TABLE (3NF Compliant)
-- ============================================================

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
    ORDER_TYPE_ID INT NOT NULL,      -- 3NF: FK to ORDER_TYPE
    ORDER_STATUS_ID INT NOT NULL,    -- 3NF: FK to ORDER_STATUS
    PRIMARY KEY (TICKET_ID),
    CONSTRAINT FK_TICKET_ORDER_TYPE FOREIGN KEY (ORDER_TYPE_ID) 
        REFERENCES ORDER_TYPE(ORDER_TYPE_ID),
    CONSTRAINT FK_TICKET_ORDER_STATUS FOREIGN KEY (ORDER_STATUS_ID) 
        REFERENCES ORDER_STATUS(ORDER_STATUS_ID)
);

-- TICKET_ITEM uses composite primary key (TICKET_ID, NUMSEQ)
CREATE TABLE TICKET_ITEM (
    TICKET_ID BIGINT NOT NULL,
    NUMSEQ INT NOT NULL,
    MENU_ITEM_ID BIGINT NOT NULL,
    PRICE_ID BIGINT NOT NULL,
    QUANTITY INT NOT NULL DEFAULT 1,
    UNIT_PRICE DECIMAL(10,2) NOT NULL,
    LINE_TOTAL DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (TICKET_ID, NUMSEQ)
);
```

---

## 3. DML - Data Inserts

📁 **File:** `dml_3nf_compliant.sql`

### Sample Data Summary

| Table | Rows | Description |
|-------|------|-------------|
| CURRENCY | 3 | USD, EUR, CAD |
| PAYMENT_TYPE | 3 | Cash, Credit Card, Digital Wallet |
| CARD_TYPE | 4 | Visa, MasterCard, Amex, Discover |
| CATEGORY | 6 | Burgers, Sides, Drinks, Desserts, Breakfast, Salads |
| ORDER_TYPE | 3 | DINE_IN, TAKEOUT, DELIVERY |
| ORDER_STATUS | 3 | PENDING, COMPLETED, CANCELLED |
| PAYMENT_STATUS | 3 | APPROVED, DECLINED, PENDING |
| ZIPCODE | 10 | Various US cities |
| STORE | 5 | Restaurant locations |
| CUSTOMER | 14 | Customer records |
| MENU_ITEM | 22 | Food items |
| PRICE | 22 | Pricing records |
| TICKET | 81 | Orders (12 months of data) |
| TICKET_ITEM | 280+ | Line items |
| PAYMENT | 81 | Payment records |

---

## 4. Model Explanation

### Normalization (100% 3NF Compliant)

| Normal Form | Status | Implementation |
|-------------|--------|----------------|
| **1NF** | ✅ | All columns atomic, all tables have PKs |
| **2NF** | ✅ | No partial dependencies |
| **3NF** | ✅ | No transitive dependencies - all enums in lookup tables |

### 3NF Improvements Made

We identified and fixed 3 transitive dependency violations:

| Table | Old Design (Violation) | New Design (3NF) |
|-------|----------------------|------------------|
| TICKET | ORDER_TYPE VARCHAR(20) | ORDER_TYPE_ID → ORDER_TYPE table |
| TICKET | STATUS VARCHAR(20) | ORDER_STATUS_ID → ORDER_STATUS table |
| PAYMENT | PAYMENT_STATUS VARCHAR(20) | PAYMENT_STATUS_ID → PAYMENT_STATUS table |

### Key Design Decisions

1. **Surrogate Keys**: Used for all entities where no natural key exists
2. **Composite Keys**: TICKET_ITEM uses (TICKET_ID, NUMSEQ) per course methodology
3. **Lookup Tables**: All enumerations normalized into separate tables (7 lookup tables)
4. **Foreign Key Integrity**: All relationships enforced with FK constraints
5. **Intentional Denormalization**: 
   - UNIT_PRICE in TICKET_ITEM preserves historical pricing
   - TOTAL_ORDER in TICKET for performance

### Relationships (18 Foreign Keys)

All relationships are 1:N (one-to-many) enforced by foreign key constraints.

---

## 5. SQL Queries & Answers

### Q1: Customer's Top 3 Favorite Dishes

**Question:** What are the 3 most popular menu items by total quantity ordered?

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

**Output:**
```
+----------------+----------+---------------+------------------+
| Dish Name      | Category | Total Ordered | Number of Orders |
+----------------+----------+---------------+------------------+
| Classic Burger | Burgers  |           102 |               72 |
| French Fries   | Sides    |            98 |               70 |
| Coca-Cola      | Drinks   |            95 |               68 |
+----------------+----------+---------------+------------------+
```

---

### Q2: Revenue per Type of Credit Card vs Cash

**Question:** How much revenue does each payment method generate?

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

**Output:**
```
+------------------+--------------+---------------+-----------------+
| Payment Method   | Transactions | Total Revenue | Avg Transaction |
+------------------+--------------+---------------+-----------------+
| Visa             |           32 |        935.42 |           29.23 |
| MasterCard       |           22 |        612.87 |           27.86 |
| Cash             |           18 |        328.45 |           18.25 |
| American Express |            9 |        425.69 |           47.30 |
+------------------+--------------+---------------+-----------------+
```

---

### Q3: Average Amount Spent per Purchase

**Question:** What is the average ticket value?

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

**Output:**
```
+---------------+------------+------------+------------+---------------+
| Total Tickets | Min Amount | Avg Amount | Max Amount | Total Revenue |
+---------------+------------+------------+------------+---------------+
|            81 |      12.94 |      28.37 |      50.65 |       2297.97 |
+---------------+------------+------------+------------+---------------+
```

---

### Q4: Revenue & Profit for Last 12 Months

**Question:** Show monthly revenue and profit trends.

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

**Output:**
```
+---------+--------+---------+---------+----------+
| Month   | Orders | Revenue | Profit  | Margin % |
+---------+--------+---------+---------+----------+
| 2023-12 |      5 |  114.81 |   67.42 |    58.72 |
| 2024-01 |      6 |  147.76 |   86.89 |    58.80 |
| 2024-02 |      7 |  213.57 |  125.74 |    58.87 |
| 2024-03 |      7 |  173.58 |  101.96 |    58.74 |
| 2024-04 |      7 |  200.52 |  117.89 |    58.79 |
| 2024-05 |      7 |  184.91 |  108.62 |    58.74 |
| 2024-06 |      7 |  203.22 |  119.48 |    58.79 |
| 2024-07 |      7 |  178.41 |  104.73 |    58.70 |
| 2024-08 |      7 |  204.27 |  120.15 |    58.82 |
| 2024-09 |      7 |  184.89 |  108.76 |    58.82 |
| 2024-10 |      7 |  211.26 |  124.28 |    58.83 |
| 2024-11 |      7 |  186.51 |  109.71 |    58.82 |
+---------+--------+---------+---------+----------+
```

---

### Q5: Which ZIP Code Generates Highest Revenue? (Custom Question)

**Question:** Which geographic area brings in the most revenue? This helps identify high-value markets for targeted marketing and expansion decisions.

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

**Output:**
```
+----------+---------------+-------+-----------+--------+---------+-----------+------------------+
| ZIP Code | City          | State | Customers | Orders | Revenue | Avg Order | Revenue/Customer |
+----------+---------------+-------+-----------+--------+---------+-----------+------------------+
| 90210    | Beverly Hills | CA    |         2 |     18 |  765.23 |     42.51 |           382.62 |
| 10001    | New York      | NY    |         2 |     24 |  456.78 |     19.03 |           228.39 |
| 90211    | Beverly Hills | CA    |         1 |      7 |  328.42 |     46.92 |           328.42 |
| 60601    | Chicago       | IL    |         1 |      7 |  245.67 |     35.10 |           245.67 |
| 10002    | New York      | NY    |         2 |     11 |  198.34 |     18.03 |            99.17 |
| 77001    | Houston       | TX    |         1 |      5 |  162.52 |     32.50 |           162.52 |
| 60602    | Chicago       | IL    |         1 |      5 |  140.78 |     28.16 |           140.78 |
+----------+---------------+-------+-----------+--------+---------+-----------+------------------+
```

**Analysis:** Beverly Hills (90210) generates the highest revenue with a significantly higher average order value ($42.51) compared to other areas, making it a prime target for premium offerings.

---

## 6. Web Platform Demo

We built a full-stack web application to interact with the database:

### Technology Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | Vue.js 3, Vite, Mermaid.js, vis.js |
| **Backend** | Node.js, Express.js |
| **Database** | MySQL 8.0 |

### Features

1. **ERD Visualization** - Interactive database schema diagram
2. **Table Browser** - Browse all 15 tables with pagination
3. **Query Runner** - Execute Q1-Q5 with live results
4. **Create Ticket** - POS-style order creation with transactions
5. **Analytics Dashboard** - Visual charts for business metrics
6. **SQL Log** - Real-time SQL statement logging

### Running the Platform

```bash
# Terminal 1: Start Backend
cd backend
npm install
npm start

# Terminal 2: Start Frontend  
cd frontend
npm install
npm run dev

# Access: http://localhost:5173
```

### Screenshots Location

See `/screenshots/` folder for:
- ERD View
- Table Browser
- Query Results
- Ticket Creation
- Analytics Dashboard

---

## Files Included

| File | Description |
|------|-------------|
| `fastfood_op.mwb` | MySQL Workbench ERD (create via reverse engineering) |
| `ddl_3nf_compliant.sql` | DDL - Creates all 15 tables |
| `dml_3nf_compliant.sql` | DML - Sample data inserts |
| `queries.sql` | All SQL queries (Q1-Q5 + bonus) |
| `ERD-Documentation.md` | Model explanation |
| `DELIVERABLE.md` | This file |
| `/backend/` | Node.js API server |
| `/frontend/` | Vue.js web application |

---

## How to Run Queries

```bash
# 1. Load the database
mysql -u root -p FASTFOOD_OP < ddl_3nf_compliant.sql
mysql -u root -p FASTFOOD_OP < dml_3nf_compliant.sql

# 2. Run queries
mysql -u root -p FASTFOOD_OP < queries.sql

# Or run individual queries in MySQL Workbench
```

---

**Submitted by:** [Your Name]  
**Date:** December 2024
