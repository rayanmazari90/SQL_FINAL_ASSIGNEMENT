/**
 * Table Routes
 * Routes for browsing database tables
 */

const express = require('express');
const router = express.Router();
const tableController = require('../controllers/tableController');

// GET /api/tables - Get list of browsable tables
router.get('/', tableController.getTableList);

// GET /api/tables/:tableName - Get table data with pagination
router.get('/:tableName', tableController.getTableData);

// GET /api/tables/:tableName/schema - Get table schema
router.get('/:tableName/schema', tableController.getTableSchema);

// GET /api/tables/:tableName/sample - Get sample rows
router.get('/:tableName/sample', tableController.getSampleRows);

module.exports = router;

