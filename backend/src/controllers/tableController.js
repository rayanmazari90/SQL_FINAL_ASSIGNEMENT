/**
 * Table Controller
 * Provides access to browse database tables
 */

const { promisePool } = require('../config/database');

// List of tables available for browsing (3NF compliant - 15 tables)
const BROWSABLE_TABLES = [
  'TICKET',
  'TICKET_ITEM',
  'MENU_ITEM',
  'PRICE',
  'PAYMENT',
  'CUSTOMER',
  'STORE',
  'CATEGORY',
  'ZIPCODE',
  'PAYMENT_TYPE',
  'CARD_TYPE',
  'CURRENCY',
  'ORDER_TYPE',      // 3NF: Order type lookup
  'ORDER_STATUS',    // 3NF: Order status lookup
  'PAYMENT_STATUS'   // 3NF: Payment status lookup
];

/**
 * Get list of browsable tables
 */
exports.getTableList = (req, res) => {
  res.json({
    success: true,
    data: BROWSABLE_TABLES
  });
};

/**
 * Get data from a specific table with pagination
 */
exports.getTableData = async (req, res) => {
  try {
    const tableName = req.params.tableName.toUpperCase();
    const limit = Math.min(parseInt(req.query.limit) || 100, 1000);
    const offset = parseInt(req.query.offset) || 0;

    // Validate table name (security - prevent SQL injection)
    if (!BROWSABLE_TABLES.includes(tableName)) {
      return res.status(404).json({
        success: false,
        error: `Table '${tableName}' not found or not accessible. Available tables: ${BROWSABLE_TABLES.join(', ')}`
      });
    }

    // Get table data
    const [rows] = await promisePool.query(
      `SELECT * FROM ${tableName} LIMIT ? OFFSET ?`,
      [limit, offset]
    );

    // Get total count
    const [[{ total }]] = await promisePool.query(
      `SELECT COUNT(*) as total FROM ${tableName}`
    );

    // Get column information
    const [columns] = await promisePool.query(
      `DESCRIBE ${tableName}`
    );

    res.json({
      success: true,
      table: tableName,
      data: rows,
      columns: columns.map(col => ({
        name: col.Field,
        type: col.Type,
        nullable: col.Null === 'YES',
        key: col.Key,
        default: col.Default
      })),
      pagination: {
        total,
        limit,
        offset,
        hasMore: offset + limit < total
      }
    });

  } catch (error) {
    console.error('Error fetching table data:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get table schema/structure
 */
exports.getTableSchema = async (req, res) => {
  try {
    const tableName = req.params.tableName.toUpperCase();

    if (!BROWSABLE_TABLES.includes(tableName)) {
      return res.status(404).json({
        success: false,
        error: `Table '${tableName}' not found`
      });
    }

    // Get column information with detailed info
    const [columns] = await promisePool.query(`
      SELECT 
        COLUMN_NAME as Field,
        COLUMN_TYPE as Type,
        IS_NULLABLE as \`Null\`,
        COLUMN_KEY as \`Key\`,
        COLUMN_DEFAULT as \`Default\`,
        EXTRA as Extra
      FROM INFORMATION_SCHEMA.COLUMNS
      WHERE TABLE_SCHEMA = ? AND TABLE_NAME = ?
      ORDER BY ORDINAL_POSITION
    `, [process.env.DB_NAME || 'FASTFOOD_OP', tableName]);

    // Get foreign key information
    const [foreignKeys] = await promisePool.query(`
      SELECT 
        COLUMN_NAME,
        REFERENCED_TABLE_NAME,
        REFERENCED_COLUMN_NAME
      FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
      WHERE TABLE_SCHEMA = ? 
        AND TABLE_NAME = ?
        AND REFERENCED_TABLE_NAME IS NOT NULL
    `, [process.env.DB_NAME || 'FASTFOOD_OP', tableName]);

    res.json({
      success: true,
      table: tableName,
      columns,
      foreignKeys
    });

  } catch (error) {
    console.error('Error fetching table schema:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get sample rows from a table
 */
exports.getSampleRows = async (req, res) => {
  try {
    const tableName = req.params.tableName.toUpperCase();
    const sampleSize = Math.min(parseInt(req.query.size) || 5, 20);

    if (!BROWSABLE_TABLES.includes(tableName)) {
      return res.status(404).json({
        success: false,
        error: `Table '${tableName}' not found`
      });
    }

    const [rows] = await promisePool.query(
      `SELECT * FROM ${tableName} LIMIT ?`,
      [sampleSize]
    );

    res.json({
      success: true,
      table: tableName,
      data: rows
    });

  } catch (error) {
    console.error('Error fetching sample rows:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

