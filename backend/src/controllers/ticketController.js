/**
 * Ticket Controller
 * Handles ticket (order) creation with transactions
 */

const { promisePool } = require('../config/database');

/**
 * Create a new ticket with items and payment
 * Uses MySQL transactions to ensure data consistency
 */
exports.createTicket = async (req, res) => {
  const connection = await promisePool.getConnection();
  const sqlLog = [];

  try {
    // Start transaction
    await connection.beginTransaction();
    sqlLog.push('BEGIN;');

    const {
      storeId,
      customerId,
      items, // Array of { menuItemId, priceId, quantity, unitPrice }
      paymentTypeId,
      cardTypeId,
      currencyId = 1, // Default to USD
      orderTypeId = 1, // Default to DINE_IN (3NF)
      orderStatusId = 2 // Default to COMPLETED (3NF)
    } = req.body;

    // Validate required fields
    if (!storeId || !items || items.length === 0 || !paymentTypeId) {
      return res.status(400).json({
        error: 'Missing required fields: storeId, items, paymentTypeId'
      });
    }

    // Calculate ticket totals
    const subtotal = items.reduce((sum, item) => sum + (item.unitPrice * item.quantity), 0);
    const taxRate = 0.08; // 8% tax
    const taxAmount = subtotal * taxRate;
    const totalOrder = subtotal + taxAmount;

    // Generate ticket number
    const ticketNumber = `TKT-${new Date().getFullYear()}-${String(Date.now()).slice(-8)}`;

    // 1. Insert TICKET (3NF: using FK IDs for ORDER_TYPE and ORDER_STATUS)
    const ticketSql = `
      INSERT INTO TICKET 
      (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE_ID, ORDER_STATUS_ID)
      VALUES (?, NOW(), ?, ?, ?, ?, ?, ?, ?, ?)
    `;
    const ticketParams = [ticketNumber, storeId, customerId || null, subtotal, taxAmount, totalOrder, currencyId, orderTypeId, orderStatusId];
    const [ticketResult] = await connection.execute(ticketSql, ticketParams);
    const ticketId = ticketResult.insertId;

    sqlLog.push(
      `INSERT INTO TICKET (TICKET_NUMBER, TICKET_DATE, STORE_ID, CUSTOMER_ID, SUBTOTAL, TAX_AMOUNT, TOTAL_ORDER, CURRENCY_ID, ORDER_TYPE_ID, ORDER_STATUS_ID) ` +
      `VALUES ('${ticketNumber}', NOW(), ${storeId}, ${customerId || 'NULL'}, ${subtotal.toFixed(2)}, ${taxAmount.toFixed(2)}, ${totalOrder.toFixed(2)}, ${currencyId}, ${orderTypeId}, ${orderStatusId});`
    );

    // 2. Insert TICKET_ITEM entries
    for (let i = 0; i < items.length; i++) {
      const item = items[i];
      const numseq = i + 1;
      const lineTotal = item.unitPrice * item.quantity;

      const itemSql = `
        INSERT INTO TICKET_ITEM 
        (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL)
        VALUES (?, ?, ?, ?, ?, ?, ?)
      `;
      const itemParams = [ticketId, numseq, item.menuItemId, item.priceId, item.quantity, item.unitPrice, lineTotal];
      await connection.execute(itemSql, itemParams);

      sqlLog.push(
        `INSERT INTO TICKET_ITEM (TICKET_ID, NUMSEQ, MENU_ITEM_ID, PRICE_ID, QUANTITY, UNIT_PRICE, LINE_TOTAL) ` +
        `VALUES (${ticketId}, ${numseq}, ${item.menuItemId}, ${item.priceId}, ${item.quantity}, ${item.unitPrice.toFixed(2)}, ${lineTotal.toFixed(2)});`
      );
    }

    // 3. Insert PAYMENT (3NF: using FK ID for PAYMENT_STATUS)
    const paymentStatusId = 1; // APPROVED
    const paymentSql = `
      INSERT INTO PAYMENT 
      (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, PAYMENT_DATE, PAYMENT_STATUS_ID)
      VALUES (?, ?, ?, ?, ?, NOW(), ?)
    `;
    const paymentParams = [ticketId, paymentTypeId, cardTypeId || null, totalOrder, currencyId, paymentStatusId];
    await connection.execute(paymentSql, paymentParams);

    sqlLog.push(
      `INSERT INTO PAYMENT (TICKET_ID, PAYMENT_TYPE_ID, CARD_TYPE_ID, AMOUNT, CURRENCY_ID, PAYMENT_DATE, PAYMENT_STATUS_ID) ` +
      `VALUES (${ticketId}, ${paymentTypeId}, ${cardTypeId || 'NULL'}, ${totalOrder.toFixed(2)}, ${currencyId}, NOW(), ${paymentStatusId});`
    );

    // Commit transaction
    await connection.commit();
    sqlLog.push('COMMIT;');

    // Return success response
    res.status(201).json({
      success: true,
      message: 'Ticket created successfully',
      data: {
        ticketId,
        ticketNumber,
        totalOrder: totalOrder.toFixed(2),
        itemCount: items.length
      },
      sqlLog,
      tablesAffected: ['TICKET', 'TICKET_ITEM', 'PAYMENT']
    });

  } catch (error) {
    // Rollback on error
    await connection.rollback();
    sqlLog.push('ROLLBACK;');

    console.error('Error creating ticket:', error);
    res.status(500).json({
      success: false,
      error: error.message,
      sqlLog
    });
  } finally {
    connection.release();
  }
};

/**
 * Get all tickets with pagination
 */
exports.getTickets = async (req, res) => {
  try {
    const limit = parseInt(req.query.limit) || 50;
    const offset = parseInt(req.query.offset) || 0;

    const [tickets] = await promisePool.query(
      `SELECT t.*, s.STORE_NAME, c.FIRST_NAME, c.LAST_NAME
       FROM TICKET t
       LEFT JOIN STORE s ON t.STORE_ID = s.STORE_ID
       LEFT JOIN CUSTOMER c ON t.CUSTOMER_ID = c.CUSTOMER_ID
       ORDER BY t.TICKET_DATE DESC
       LIMIT ? OFFSET ?`,
      [limit, offset]
    );

    const [[{ total }]] = await promisePool.query('SELECT COUNT(*) as total FROM TICKET');

    res.json({
      success: true,
      data: tickets,
      pagination: {
        total,
        limit,
        offset,
        hasMore: offset + limit < total
      }
    });
  } catch (error) {
    console.error('Error fetching tickets:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

/**
 * Get ticket details by ID
 */
exports.getTicketById = async (req, res) => {
  try {
    const ticketId = req.params.id;

    // Get ticket header
    const [[ticket]] = await promisePool.query(
      `SELECT t.*, s.STORE_NAME, c.FIRST_NAME, c.LAST_NAME, c.EMAIL
       FROM TICKET t
       LEFT JOIN STORE s ON t.STORE_ID = s.STORE_ID
       LEFT JOIN CUSTOMER c ON t.CUSTOMER_ID = c.CUSTOMER_ID
       WHERE t.TICKET_ID = ?`,
      [ticketId]
    );

    if (!ticket) {
      return res.status(404).json({
        success: false,
        error: 'Ticket not found'
      });
    }

    // Get ticket items
    const [items] = await promisePool.query(
      `SELECT ti.*, m.MENU_ITEM_NAME, m.MENU_ITEM_DESC
       FROM TICKET_ITEM ti
       JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
       WHERE ti.TICKET_ID = ?
       ORDER BY ti.NUMSEQ`,
      [ticketId]
    );

    // Get payment
    const [[payment]] = await promisePool.query(
      `SELECT p.*, pt.PAYMENT_TYPE_NAME, ct.CARD_TYPE_NAME
       FROM PAYMENT p
       JOIN PAYMENT_TYPE pt ON p.PAYMENT_TYPE_ID = pt.PAYMENT_TYPE_ID
       LEFT JOIN CARD_TYPE ct ON p.CARD_TYPE_ID = ct.CARD_TYPE_ID
       WHERE p.TICKET_ID = ?`,
      [ticketId]
    );

    res.json({
      success: true,
      data: {
        ticket,
        items,
        payment
      }
    });
  } catch (error) {
    console.error('Error fetching ticket:', error);
    res.status(500).json({
      success: false,
      error: error.message
    });
  }
};

