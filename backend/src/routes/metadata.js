/**
 * Metadata Routes
 * Routes for database metadata and visualization data
 */

const express = require('express');
const router = express.Router();
const metadataController = require('../controllers/metadataController');

// GET /api/metadata/counts - Get row counts for all tables
router.get('/counts', metadataController.getTableCounts);

// GET /api/metadata/erd - Get ERD structure
router.get('/erd', metadataController.getERDStructure);

// GET /api/metadata/stats - Get database statistics
router.get('/stats', metadataController.getDatabaseStats);

// GET /api/metadata/menu-items - Get menu items for forms
router.get('/menu-items', metadataController.getMenuItems);

// GET /api/metadata/lookup - Get lookup data (payment types, etc.)
router.get('/lookup', metadataController.getLookupData);

module.exports = router;

