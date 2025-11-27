# Fast-Food Restaurant Backend API

Node.js + Express backend for the Fast-Food Restaurant Database System.

## Features

- **Transaction Support**: CREATE/COMMIT/ROLLBACK for ticket creation
- **Business Intelligence Queries**: Pre-built queries (Q1-Q5)
- **Table Browsing**: Browse all database tables with pagination
- **Metadata API**: ERD structure, table counts, statistics
- **SQL Logging**: Track all SQL statements executed

## Prerequisites

- Node.js 18+ 
- MySQL 8.0+
- Database `FASTFOOD_OP` created and populated

## Installation

1. Install dependencies:
```bash
cd backend
npm install
```

2. Create `.env` file (copy from `.env.example`):
```bash
cp .env.example .env
```

3. Edit `.env` with your MySQL credentials:
```
DB_HOST=localhost
DB_PORT=3306
DB_USER=fastfood_user
DB_PASSWORD=fastfood_pass123
DB_NAME=FASTFOOD_OP
PORT=3001
```

## Running the Server

### Development mode (with auto-reload):
```bash
npm run dev
```

### Production mode:
```bash
npm start
```

The server will start on `http://localhost:3001`

## API Endpoints

### Health Check
- `GET /health` - Server health status

### Tickets (Orders)
- `POST /api/tickets` - Create new ticket (with transaction)
- `GET /api/tickets` - Get all tickets (paginated)
- `GET /api/tickets/:id` - Get ticket by ID with items and payment

### Queries (Business Intelligence)
- `GET /api/queries` - List available queries
- `GET /api/queries/:id` - Execute query (q1, q2, q3, q4, q5)
- `GET /api/queries/all` - Execute all queries at once

### Tables (Browse Data)
- `GET /api/tables` - List browsable tables
- `GET /api/tables/:tableName` - Get table data (paginated)
- `GET /api/tables/:tableName/schema` - Get table schema
- `GET /api/tables/:tableName/sample` - Get sample rows

### Metadata (Visualization Data)
- `GET /api/metadata/counts` - Row counts for all tables
- `GET /api/metadata/erd` - ERD structure (nodes & edges)
- `GET /api/metadata/stats` - Database statistics
- `GET /api/metadata/menu-items` - Menu items for forms
- `GET /api/metadata/lookup` - Lookup data (payment types, stores, etc.)

## Example: Create Ticket

**POST** `/api/tickets`

Request body:
```json
{
  "storeId": 1,
  "customerId": 1,
  "currencyId": 1,
  "paymentTypeId": 2,
  "cardTypeId": 1,
  "items": [
    {
      "menuItemId": 1,
      "priceId": 1,
      "quantity": 2,
      "unitPrice": 8.99
    },
    {
      "menuItemId": 6,
      "priceId": 6,
      "quantity": 2,
      "unitPrice": 3.49
    }
  ]
}
```

Response:
```json
{
  "success": true,
  "message": "Ticket created successfully",
  "data": {
    "ticketId": 82,
    "ticketNumber": "TKT-2024-12345678",
    "totalOrder": "27.58",
    "itemCount": 2
  },
  "sqlLog": [
    "BEGIN;",
    "INSERT INTO TICKET ...",
    "INSERT INTO TICKET_ITEM ...",
    "INSERT INTO PAYMENT ...",
    "COMMIT;"
  ],
  "tablesAffected": ["TICKET", "TICKET_ITEM", "PAYMENT"]
}
```

## Project Structure

```
backend/
├── src/
│   ├── config/
│   │   └── database.js         # MySQL connection pool
│   ├── controllers/
│   │   ├── ticketController.js
│   │   ├── queryController.js
│   │   ├── tableController.js
│   │   └── metadataController.js
│   ├── routes/
│   │   ├── tickets.js
│   │   ├── queries.js
│   │   ├── tables.js
│   │   └── metadata.js
│   └── server.js               # Express app entry point
├── package.json
├── .env.example
└── README.md
```

## Technologies

- **Express.js**: Web framework
- **mysql2**: MySQL client with promise support
- **cors**: CORS middleware
- **dotenv**: Environment variables
- **body-parser**: Request body parsing

## Development

Install nodemon for auto-reload during development:
```bash
npm install -g nodemon
npm run dev
```

## Error Handling

All endpoints return consistent JSON responses:

Success:
```json
{
  "success": true,
  "data": { ... }
}
```

Error:
```json
{
  "success": false,
  "error": "Error message"
}
```

## Transaction Management

Ticket creation uses MySQL transactions:
1. `BEGIN` - Start transaction
2. `INSERT INTO TICKET` - Create ticket
3. `INSERT INTO TICKET_ITEM` - Add line items
4. `INSERT INTO PAYMENT` - Record payment
5. `COMMIT` - Finalize (or `ROLLBACK` on error)

All SQL statements are logged and returned to the client for visualization.

