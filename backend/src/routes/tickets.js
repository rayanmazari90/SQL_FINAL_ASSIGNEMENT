/**
 * Ticket Routes
 * Routes for ticket/order management
 */

const express = require('express');
const router = express.Router();
const ticketController = require('../controllers/ticketController');

// POST /api/tickets - Create new ticket
router.post('/', ticketController.createTicket);

// GET /api/tickets - Get all tickets (with pagination)
router.get('/', ticketController.getTickets);

// GET /api/tickets/:id - Get ticket by ID
router.get('/:id', ticketController.getTicketById);

module.exports = router;

