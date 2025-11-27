/**
 * Metadata Controller
 * Provides database metadata for visualization
 */

const { promisePool } = require('../config/database');

/**
 * Get row counts for all tables
 */
exports.getTableCounts = async (req, res) => {
  try {
    const tables = [
      'CURRENCY',
      'PAYMENT_TYPE',
      'CARD_TYPE',
      'CATEGORY',
      'ZIPCODE',
      'STORE',
      'CUSTOMER',
      'MENU_ITEM',
      'PRICE',
      'TICKET',
      'TICKET_ITEM',
      'PAYMENT'
    ];

    const counts = {};

    for (const table of tables) {
      const [[{ count }]] = await promisePool.query(
        `SELECT COUNT(*) as count FROM ${table}`
      );
      counts[table] = count;
    }

    res.json({
      success: true,
      data: counts,
      timestamp: new Date().toISOString()
    });

  } catch (error) {
    console.error('Error fetching table counts:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get ERD structure (tables and relationships)
 */
exports.getERDStructure = async (req, res) => {
  try {
    // Define the ERD structure
    const erdStructure = {
      nodes: [
        { id: 'CURRENCY', label: 'CURRENCY', type: 'lookup', color: '#E8F4F8' },
        { id: 'PAYMENT_TYPE', label: 'PAYMENT_TYPE', type: 'lookup', color: '#E8F4F8' },
        { id: 'CARD_TYPE', label: 'CARD_TYPE', type: 'lookup', color: '#E8F4F8' },
        { id: 'CATEGORY', label: 'CATEGORY', type: 'lookup', color: '#E8F4F8' },
        { id: 'ZIPCODE', label: 'ZIPCODE', type: 'geographic', color: '#FFF3E0' },
        { id: 'STORE', label: 'STORE', type: 'entity', color: '#E8EAF6' },
        { id: 'CUSTOMER', label: 'CUSTOMER', type: 'entity', color: '#E8EAF6' },
        { id: 'MENU_ITEM', label: 'MENU_ITEM', type: 'product', color: '#F3E5F5' },
        { id: 'PRICE', label: 'PRICE', type: 'product', color: '#F3E5F5' },
        { id: 'TICKET', label: 'TICKET', type: 'transaction', color: '#E0F2F1' },
        { id: 'TICKET_ITEM', label: 'TICKET_ITEM', type: 'transaction', color: '#E0F2F1' },
        { id: 'PAYMENT', label: 'PAYMENT', type: 'transaction', color: '#E0F2F1' }
      ],
      edges: [
        { from: 'ZIPCODE', to: 'STORE', label: '1:N' },
        { from: 'ZIPCODE', to: 'CUSTOMER', label: '1:N' },
        { from: 'CATEGORY', to: 'MENU_ITEM', label: '1:N' },
        { from: 'MENU_ITEM', to: 'PRICE', label: '1:N' },
        { from: 'CURRENCY', to: 'PRICE', label: '1:N' },
        { from: 'STORE', to: 'TICKET', label: '1:N' },
        { from: 'CUSTOMER', to: 'TICKET', label: '1:N' },
        { from: 'CURRENCY', to: 'TICKET', label: '1:N' },
        { from: 'TICKET', to: 'TICKET_ITEM', label: '1:N' },
        { from: 'MENU_ITEM', to: 'TICKET_ITEM', label: '1:N' },
        { from: 'PRICE', to: 'TICKET_ITEM', label: '1:N' },
        { from: 'TICKET', to: 'PAYMENT', label: '1:N' },
        { from: 'PAYMENT_TYPE', to: 'PAYMENT', label: '1:N' },
        { from: 'CARD_TYPE', to: 'PAYMENT', label: '1:N' },
        { from: 'CURRENCY', to: 'PAYMENT', label: '1:N' }
      ]
    };

    // Get current row counts for each table
    const counts = {};
    for (const node of erdStructure.nodes) {
      const [[{ count }]] = await promisePool.query(
        `SELECT COUNT(*) as count FROM ${node.id}`
      );
      counts[node.id] = count;
    }

    res.json({
      success: true,
      data: {
        ...erdStructure,
        counts
      }
    });

  } catch (error) {
    console.error('Error fetching ERD structure:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get database statistics
 */
exports.getDatabaseStats = async (req, res) => {
  try {
    // Total tickets
    const [[{ totalTickets }]] = await promisePool.query(
      'SELECT COUNT(*) as totalTickets FROM TICKET'
    );

    // Total revenue
    const [[{ totalRevenue }]] = await promisePool.query(
      'SELECT SUM(TOTAL_ORDER) as totalRevenue FROM TICKET WHERE STATUS = "COMPLETED"'
    );

    // Total customers
    const [[{ totalCustomers }]] = await promisePool.query(
      'SELECT COUNT(*) as totalCustomers FROM CUSTOMER'
    );

    // Total menu items
    const [[{ totalMenuItems }]] = await promisePool.query(
      'SELECT COUNT(*) as totalMenuItems FROM MENU_ITEM WHERE IS_ACTIVE = TRUE'
    );

    // Average ticket value
    const [[{ avgTicketValue }]] = await promisePool.query(
      'SELECT AVG(TOTAL_ORDER) as avgTicketValue FROM TICKET WHERE STATUS = "COMPLETED"'
    );

    // Most popular payment method
    const [[popularPayment]] = await promisePool.query(`
      SELECT pt.PAYMENT_TYPE_NAME, COUNT(*) as count
      FROM PAYMENT p
      JOIN PAYMENT_TYPE pt ON p.PAYMENT_TYPE_ID = pt.PAYMENT_TYPE_ID
      GROUP BY pt.PAYMENT_TYPE_NAME
      ORDER BY count DESC
      LIMIT 1
    `);

    res.json({
      success: true,
      data: {
        totalTickets,
        totalRevenue: parseFloat(totalRevenue || 0).toFixed(2),
        totalCustomers,
        totalMenuItems,
        avgTicketValue: parseFloat(avgTicketValue || 0).toFixed(2),
        popularPayment: popularPayment || { PAYMENT_TYPE_NAME: 'N/A', count: 0 }
      }
    });

  } catch (error) {
    console.error('Error fetching database stats:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get menu items for ticket creation form
 */
exports.getMenuItems = async (req, res) => {
  try {
    const [menuItems] = await promisePool.query(`
      SELECT 
        m.MENU_ITEM_ID,
        m.MENU_ITEM_NAME,
        m.MENU_ITEM_DESC,
        c.CATEGORY_NAME,
        p.PRICE_ID,
        p.SALE_PRICE,
        p.COST
      FROM MENU_ITEM m
      JOIN CATEGORY c ON m.CATEGORY_ID = c.CATEGORY_ID
      JOIN PRICE p ON m.MENU_ITEM_ID = p.MENU_ITEM_ID
      WHERE m.IS_ACTIVE = TRUE AND p.IS_CURRENT = TRUE
      ORDER BY c.DISPLAY_ORDER, m.MENU_ITEM_NAME
    `);

    res.json({
      success: true,
      data: menuItems
    });

  } catch (error) {
    console.error('Error fetching menu items:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get lookup data (payment types, card types, stores, customers)
 */
exports.getLookupData = async (req, res) => {
  try {
    const [paymentTypes] = await promisePool.query('SELECT * FROM PAYMENT_TYPE');
    const [cardTypes] = await promisePool.query('SELECT * FROM CARD_TYPE');
    const [stores] = await promisePool.query('SELECT * FROM STORE WHERE IS_ACTIVE = TRUE');
    const [customers] = await promisePool.query('SELECT CUSTOMER_ID, FIRST_NAME, LAST_NAME, EMAIL FROM CUSTOMER LIMIT 100');
    const [currencies] = await promisePool.query('SELECT * FROM CURRENCY');

    res.json({
      success: true,
      data: {
        paymentTypes,
        cardTypes,
        stores,
        customers,
        currencies
      }
    });

  } catch (error) {
    console.error('Error fetching lookup data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

