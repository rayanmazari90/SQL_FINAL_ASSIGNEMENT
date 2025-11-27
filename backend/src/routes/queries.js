/**
 * Query Routes
 * Routes for executing business intelligence queries (Q1-Q5)
 */

const express = require('express');
const router = express.Router();
const queryController = require('../controllers/queryController');

// GET /api/queries - Get list of available queries
router.get('/', queryController.getQueryList);

// GET /api/queries/all - Execute all queries
router.get('/all', queryController.executeAllQueries);

// GET /api/queries/:id - Execute specific query (q1, q2, q3, q4, q5)
router.get('/:id', queryController.executeQuery);

module.exports = router;

