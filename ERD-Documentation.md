# Fast-Food Restaurant - Entity Relationship Diagram (ERD)

## Database Model Overview

This operational database follows normalized design principles as taught in the SQL-Based Data Architectures course, similar to the IE Grocery Store model.

## ERD Structure

### Visual Hierarchy (Top to Bottom)

```
                         CURRENCY
                             |
    +------------------------+------------------------+
    |                        |                        |
PAYMENT_TYPE          CARD_TYPE                 CATEGORY
    |                        |                        |
    |                   ZIPCODE                       |
    |                   /    \                        |
    |              STORE    CUSTOMER              MENU_ITEM
    |                \        /                       |
    |                 TICKET                       PRICE
    |                 /    \                          |
    +----------PAYMENT    TICKET_ITEM ----------------+
```

## Entity Descriptions

### 1. LOOKUP TABLES (Normalized Enumerations)

#### CURRENCY
- **Purpose:** Store currency types (USD, EUR, etc.)
- **PK:** CURRENCY_ID (INT, AUTO_INCREMENT)
- **Attributes:** CURRENCY_CODE (CHAR(3)), CURRENCY_NAME, SYMBOL
- **Relationships:** Referenced by PRICE, TICKET, PAYMENT

#### PAYMENT_TYPE
- **Purpose:** Payment methods (Cash, Credit Card)
- **PK:** PAYMENT_TYPE_ID (INT, AUTO_INCREMENT)
- **Attributes:** PAYMENT_TYPE_NAME, PAYMENT_TYPE_DESC
- **Relationships:** 1→N to PAYMENT

#### CARD_TYPE
- **Purpose:** Credit card brands (Visa, MasterCard, Amex)
- **PK:** CARD_TYPE_ID (INT, AUTO_INCREMENT)
- **Attributes:** CARD_TYPE_NAME, CARD_TYPE_CODE
- **Relationships:** 1→N to PAYMENT

#### CATEGORY
- **Purpose:** Menu item categories (Burgers, Sides, Drinks, Desserts)
- **PK:** CATEGORY_ID (INT, AUTO_INCREMENT)
- **Attributes:** CATEGORY_NAME, CATEGORY_DESC, DISPLAY_ORDER
- **Relationships:** 1→N to MENU_ITEM

### 2. GEOGRAPHIC DATA

#### ZIPCODE
- **Purpose:** Geographic locations for customers and stores
- **PK:** ZIPCODE_ID (INT, AUTO_INCREMENT)
- **Attributes:** ZIPCODE (VARCHAR(10)), CITY, STATE_CODE, COUNTRY_CODE
- **Relationships:** 1→N to CUSTOMER, 1→N to STORE

### 3. SUPPORTING ENTITIES

#### STORE
- **Purpose:** Restaurant locations
- **PK:** STORE_ID (INT, AUTO_INCREMENT)
- **Attributes:** STORE_NAME, STORE_NUMBER, ADDRESS_LINE1, ADDRESS_LINE2, PHONE, OPEN_DATE, IS_ACTIVE
- **Foreign Keys:** ZIPCODE_ID → ZIPCODE
- **Relationships:** 1→N to TICKET

#### CUSTOMER
- **Purpose:** Customer records
- **PK:** CUSTOMER_ID (BIGINT, AUTO_INCREMENT - surrogate key)
- **Attributes:** FIRST_NAME, LAST_NAME, EMAIL, PHONE, REGISTRATION_DATE
- **Foreign Keys:** ZIPCODE_ID → ZIPCODE
- **Relationships:** 1→N to TICKET
- **Note:** Using surrogate key as no natural key exists

### 4. PRODUCT/MENU DATA

#### MENU_ITEM
- **Purpose:** Fast-food products/dishes (equivalent to PRODUCT in store model)
- **PK:** MENU_ITEM_ID (BIGINT, AUTO_INCREMENT)
- **Attributes:** MENU_ITEM_NAME, MENU_ITEM_DESC, SKU, IS_ACTIVE, CREATED_DATE
- **Foreign Keys:** CATEGORY_ID → CATEGORY
- **Relationships:** 1→N to PRICE, 1→N to TICKET_ITEM

#### PRICE
- **Purpose:** Cost and sale price per menu item (supports profit calculation)
- **PK:** PRICE_ID (BIGINT, AUTO_INCREMENT)
- **Attributes:** COST, SALE_PRICE, TAX_RATE, PROMO_PRICE, EFFECTIVE_DATE, END_DATE, IS_CURRENT
- **Foreign Keys:** 
  - MENU_ITEM_ID → MENU_ITEM
  - CURRENCY_ID → CURRENCY
- **Relationships:** Referenced by TICKET_ITEM
- **Business Rule:** Allows price history tracking with effective dates

### 5. OPERATIONAL/TRANSACTIONAL DATA

#### TICKET
- **Purpose:** Main order/purchase record (similar to POS ticket)
- **PK:** TICKET_ID (BIGINT, AUTO_INCREMENT)
- **Attributes:** TICKET_NUMBER, TICKET_DATE, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, ORDER_TYPE, STATUS
- **Foreign Keys:**
  - STORE_ID → STORE
  - CUSTOMER_ID → CUSTOMER (nullable - walk-in customers)
  - CURRENCY_ID → CURRENCY
- **Relationships:** 1→N to TICKET_ITEM, 1→N to PAYMENT

#### TICKET_ITEM
- **Purpose:** Line items per ticket (dishes ordered)
- **PK:** Composite (TICKET_ID, NUMSEQ) - as per course methodology
- **Attributes:** QUANTITY, UNIT_PRICE, LINE_TOTAL, NOTES
- **Foreign Keys:**
  - TICKET_ID → TICKET
  - MENU_ITEM_ID → MENU_ITEM
  - PRICE_ID → PRICE
- **Business Rule:** NUMSEQ ensures ordered list of items per ticket

#### PAYMENT
- **Purpose:** Payment transactions (cash and card)
- **PK:** PAYMENT_ID (BIGINT, AUTO_INCREMENT)
- **Attributes:** AMOUNT, PAYMENT_DATE, CARD_LAST_FOUR, AUTHORIZATION_CODE, PAYMENT_STATUS
- **Foreign Keys:**
  - TICKET_ID → TICKET
  - PAYMENT_TYPE_ID → PAYMENT_TYPE
  - CARD_TYPE_ID → CARD_TYPE (nullable - not needed for cash)
  - CURRENCY_ID → CURRENCY
- **Relationships:** N→1 to TICKET (supports split payments)

## Key Relationships Summary

| Parent Table | Child Table | Cardinality | FK Column |
|--------------|-------------|-------------|-----------|
| CURRENCY | PRICE | 1→N | CURRENCY_ID |
| CURRENCY | TICKET | 1→N | CURRENCY_ID |
| CURRENCY | PAYMENT | 1→N | CURRENCY_ID |
| PAYMENT_TYPE | PAYMENT | 1→N | PAYMENT_TYPE_ID |
| CARD_TYPE | PAYMENT | 1→N | CARD_TYPE_ID |
| CATEGORY | MENU_ITEM | 1→N | CATEGORY_ID |
| ZIPCODE | STORE | 1→N | ZIPCODE_ID |
| ZIPCODE | CUSTOMER | 1→N | ZIPCODE_ID |
| STORE | TICKET | 1→N | STORE_ID |
| CUSTOMER | TICKET | 1→N | CUSTOMER_ID |
| MENU_ITEM | PRICE | 1→N | MENU_ITEM_ID |
| MENU_ITEM | TICKET_ITEM | 1→N | MENU_ITEM_ID |
| PRICE | TICKET_ITEM | 1→N | PRICE_ID |
| TICKET | TICKET_ITEM | 1→N | TICKET_ID (part of PK) |
| TICKET | PAYMENT | 1→N | TICKET_ID |

## Normalization Decisions

### 1st Normal Form (1NF)
- All attributes are atomic (no repeating groups)
- Each table has a primary key
- No multi-valued attributes

### 2nd Normal Form (2NF)
- All 1NF requirements met
- No partial dependencies (all non-key attributes depend on entire PK)
- Example: TICKET_ITEM has composite PK (TICKET_ID, NUMSEQ); all attributes depend on both

### 3rd Normal Form (3NF)
- All 2NF requirements met
- No transitive dependencies
- Example: Payment methods extracted to PAYMENT_TYPE and CARD_TYPE tables instead of storing as text in PAYMENT

### Denormalization Choices
- UNIT_PRICE stored in TICKET_ITEM (in addition to PRICE table) to preserve historical pricing
- TOTAL_ORDER calculated and stored in TICKET for performance (avoids recalculation)

## Design Principles Applied (from Course)

1. **Surrogate Keys:** Used for CUSTOMER, MENU_ITEM, PRICE, TICKET, PAYMENT where no natural key exists
2. **Composite Keys:** TICKET_ITEM uses (TICKET_ID, NUMSEQ) following course methodology
3. **Lookup Tables:** All enumerations (payment types, card types, categories) normalized into separate tables
4. **Foreign Key Integrity:** All relationships enforced with FK constraints
5. **Domain Constraints:** CHECK constraints for positive amounts and quantities
6. **Temporal Data:** PRICE table supports effective dating for price history

## MySQL Workbench Instructions

To create the `.mwb` file:

1. Open MySQL Workbench
2. File → New Model
3. Add EER Diagram
4. Create tables in this order (respecting dependencies):
   - CURRENCY, PAYMENT_TYPE, CARD_TYPE, CATEGORY, ZIPCODE
   - STORE, CUSTOMER, MENU_ITEM
   - PRICE, TICKET
   - TICKET_ITEM, PAYMENT
5. Add relationships (FK) by dragging from parent PK to child FK
6. Set cardinality: 1:n for all relationships
7. Configure PK/FK constraints, indexes, data types
8. Database → Forward Engineer → Generate DDL
9. Save model as `fastfood_op.mwb`

## Visual Export

Export ERD as PNG:
- Model → Export → Export as PNG
- Use for documentation and reports

