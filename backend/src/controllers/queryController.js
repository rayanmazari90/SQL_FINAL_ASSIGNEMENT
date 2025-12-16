/**
 * Query Controller
 * Executes predefined business intelligence queries (Q1-Q5)
 */

const { promisePool } = require('../config/database');

// Query definitions with their SQL
const QUERIES = {
  q1: {
    name: 'Top 3 Favorite Dishes',
    description: 'Most popular menu items by total quantity ordered',
    sql: `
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
      LIMIT 3
    `
  },
  q2: {
    name: 'Revenue by Payment Method',
    description: 'Total revenue per payment type (Cash, Visa, MasterCard, etc.)',
    sql: `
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
      ORDER BY SUM(p.AMOUNT) DESC
    `
  },
  q3: {
    name: 'Average Amount per Purchase',
    description: 'Average ticket value and related statistics',
    sql: `
      SELECT 
        COUNT(t.TICKET_ID) AS 'Total Tickets',
        ROUND(MIN(t.TOTAL_ORDER), 2) AS 'Min Amount',
        ROUND(AVG(t.TOTAL_ORDER), 2) AS 'Avg Amount',
        ROUND(MAX(t.TOTAL_ORDER), 2) AS 'Max Amount',
        ROUND(SUM(t.TOTAL_ORDER), 2) AS 'Total Revenue'
      FROM TICKET t
      JOIN ORDER_STATUS os ON t.ORDER_STATUS_ID = os.ORDER_STATUS_ID
      WHERE os.ORDER_STATUS_NAME = 'COMPLETED'
    `
  },
  q4: {
    name: 'Revenue & Profit - Last 12 Months',
    description: 'Monthly revenue and profit trends for line chart',
    sql: `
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
      ORDER BY DATE_FORMAT(t.TICKET_DATE, '%Y-%m')
    `
  },
  q5: {
    name: 'Revenue by ZIP Code',
    description: 'Which geographic areas generate the most revenue',
    sql: `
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
      ORDER BY SUM(t.TOTAL_ORDER) DESC
    `
  }
};

/**
 * Get list of available queries
 */
exports.getQueryList = (req, res) => {
  const queryList = Object.keys(QUERIES).map(key => ({
    id: key,
    name: QUERIES[key].name,
    description: QUERIES[key].description
  }));

  res.json({
    success: true,
    data: queryList
  });
};

/**
 * Execute a specific query by ID
 */
exports.executeQuery = async (req, res) => {
  try {
    const queryId = req.params.id.toLowerCase();

    if (!QUERIES[queryId]) {
      return res.status(404).json({
        success: false,
        error: `Query '${queryId}' not found. Available queries: ${Object.keys(QUERIES).join(', ')}`
      });
    }

    const query = QUERIES[queryId];
    const [results] = await promisePool.query(query.sql);

    res.json({
      success: true,
      query: {
        id: queryId,
        name: query.name,
        description: query.description,
        sql: query.sql.trim()
      },
      data: results,
      rowCount: results.length
    });

  } catch (error) {
    console.error('Error executing query:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Execute all queries at once (for dashboard)
 */
exports.executeAllQueries = async (req, res) => {
  try {
    const results = {};

    for (const [key, query] of Object.entries(QUERIES)) {
      const [data] = await promisePool.query(query.sql);
      results[key] = {
        name: query.name,
        description: query.description,
        data
      };
    }

    res.json({
      success: true,
      data: results
    });

  } catch (error) {
    console.error('Error executing all queries:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

