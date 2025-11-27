/**
 * Fast-Food Restaurant Backend Server
 * Main entry point for the Express API
 */

const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();

const { testConnection } = require('./config/database');

// Import routes
const ticketRoutes = require('./routes/tickets');
const queryRoutes = require('./routes/queries');
const tableRoutes = require('./routes/tables');
const metadataRoutes = require('./routes/metadata');

const app = express();
const PORT = process.env.PORT || 3001;

// Middleware
app.use(cors({
  origin: process.env.CORS_ORIGIN || 'http://localhost:5173',
  credentials: true
}));
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Request logging middleware
app.use((req, res, next) => {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.path}`);
  next();
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({
    status: 'ok',
    timestamp: new Date().toISOString(),
    service: 'Fast-Food Restaurant API'
  });
});

// API Routes
app.use('/api/tickets', ticketRoutes);
app.use('/api/queries', queryRoutes);
app.use('/api/tables', tableRoutes);
app.use('/api/metadata', metadataRoutes);

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'Fast-Food Restaurant API',
    version: '1.0.0',
    endpoints: {
      health: '/health',
      tickets: '/api/tickets',
      queries: '/api/queries',
      tables: '/api/tables',
      metadata: '/api/metadata'
    }
  });
});

// Error handling middleware
app.use((err, req, res, next) => {
  console.error('Error:', err);
  res.status(err.status || 500).json({
    error: {
      message: err.message || 'Internal server error',
      status: err.status || 500
    }
  });
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({
    error: {
      message: 'Endpoint not found',
      status: 404
    }
  });
});

// Start server
const startServer = async () => {
  // Test database connection first
  const dbConnected = await testConnection();
  
  if (!dbConnected) {
    console.error('Failed to connect to database. Please check your configuration.');
    console.error('Make sure MySQL is running and the database FASTFOOD_OP exists.');
    process.exit(1);
  }

  app.listen(PORT, () => {
    console.log(`\n🚀 Server running on port ${PORT}`);
    console.log(`📍 API available at http://localhost:${PORT}`);
    console.log(`📊 Database: ${process.env.DB_NAME || 'FASTFOOD_OP'}`);
    console.log(`\nPress Ctrl+C to stop the server\n`);
  });
};

// Handle graceful shutdown
process.on('SIGTERM', () => {
  console.log('SIGTERM signal received: closing HTTP server');
  process.exit(0);
});

process.on('SIGINT', () => {
  console.log('\nSIGINT signal received: closing HTTP server');
  process.exit(0);
});

startServer();

module.exports = app;

