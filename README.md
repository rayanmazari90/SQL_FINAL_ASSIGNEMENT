# Fast-Food Restaurant Database System

A comprehensive database system for managing fast-food restaurant operations with an interactive web platform for real-time visualization of database transactions and business analytics.

## 🎯 Project Overview

This project was developed for a SQL-Based Data Architectures course. It demonstrates:

- **Normalized Database Design**: Following IE Grocery Store model principles
- **Transaction Management**: BEGIN/COMMIT/ROLLBACK for data consistency
- **Business Intelligence**: 5 analytical queries for restaurant insights
- **Interactive Visualization**: Real-time ERD and SQL logging
- **Full-Stack Implementation**: MySQL + Node.js + Vue.js

## 📊 Business Case

The system models the operational database for a fast-food restaurant chain, supporting:

- Point-of-Sale (POS) ticket creation
- Menu item management with pricing and costs
- Multiple payment methods (Cash, Visa, MasterCard, Amex)
- Customer and store location tracking
- Revenue and profit analysis

## 🗂️ Project Structure

```
GROUP PROJECT/
├── mysql-setup.md              # MySQL installation guide
├── ERD-Documentation.md        # Complete ERD documentation
├── ddl.sql                     # Database schema (DDL)
├── dml_inserts.sql            # Sample data (DML)
├── queries.sql                 # 5 business intelligence queries
├── backend/                    # Node.js + Express API
│   ├── src/
│   │   ├── config/            # Database connection
│   │   ├── controllers/       # Business logic
│   │   ├── routes/            # API endpoints
│   │   └── server.js          # Express app
│   ├── package.json
│   └── README.md
├── frontend/                   # Vue.js web application
│   ├── src/
│   │   ├── components/
│   │   │   ├── ActionPanel/
│   │   │   └── VisualizationPanel/
│   │   ├── App.vue
│   │   └── api.js
│   ├── package.json
│   └── README.md
└── README.md                   # This file
```

## 📚 Database Design

### Entity Relationship Model

The database follows a normalized design with:

**Lookup Tables** (Normalized enumerations):
- `CURRENCY`, `PAYMENT_TYPE`, `CARD_TYPE`, `CATEGORY`

**Geographic Data**:
- `ZIPCODE` (for customer and store locations)

**Supporting Entities**:
- `STORE` (restaurant locations)
- `CUSTOMER` (customer records)

**Product/Menu Data**:
- `MENU_ITEM` (dishes/products)
- `PRICE` (cost, sale price, effective dating)

**Operational/Transactional Data**:
- `TICKET` (orders/purchases)
- `TICKET_ITEM` (line items with composite PK)
- `PAYMENT` (payment transactions)

### Key Design Principles

1. **Surrogate Keys**: Used where no natural key exists
2. **Composite Keys**: TICKET_ITEM uses (TICKET_ID, NUMSEQ)
3. **Normalization**: All enumerations extracted to lookup tables
4. **Foreign Key Integrity**: All relationships enforced
5. **Domain Constraints**: CHECK constraints for positive amounts
6. **Temporal Data**: PRICE supports effective dating

## 🔍 Business Intelligence Queries

### Q1: Top 3 Favorite Dishes
Identifies the most popular menu items by total quantity ordered.

### Q2: Revenue by Payment Method
Breaks down revenue by Cash, Visa, MasterCard, and American Express.

### Q3: Average Amount per Purchase
Calculates average ticket value and related statistics.

### Q4: Revenue & Profit - Last 12 Months
Monthly trends for line chart visualization with profit margins.

### Q5: Revenue by ZIP Code (Custom)
Geographic analysis showing which areas generate the most revenue.

## 🚀 Getting Started

### Prerequisites

- MySQL 8.0+
- Node.js 18+
- npm or yarn
- Modern web browser

### Installation Steps

#### 1. Setup MySQL Database

```bash
# Install MySQL (macOS)
brew install mysql
brew services start mysql

# Login to MySQL
mysql -u root -p

# Create database
CREATE DATABASE FASTFOOD_OP;
USE FASTFOOD_OP;

# Run DDL to create tables
source ddl.sql;

# Load sample data
source dml_inserts.sql;
```

#### 2. Setup Backend API

```bash
cd backend
npm install

# Create .env file
cp .env.example .env

# Edit .env with your MySQL credentials
# DB_HOST=localhost
# DB_USER=fastfood_user
# DB_PASSWORD=fastfood_pass123
# DB_NAME=FASTFOOD_OP

# Start server
npm run dev
```

Server runs on `http://localhost:3001`

#### 3. Setup Frontend

```bash
cd frontend
npm install

# Start development server
npm run dev
```

Application runs on `http://localhost:5173`

### Quick Test

1. Open `http://localhost:5173` in your browser
2. Check that stats appear in the header
3. Try creating a ticket in the "Create Ticket" tab
4. Watch the SQL log and ERD visualization update in real-time
5. Run queries in the "Run Queries" tab
6. View the revenue/profit chart for Q4

## 📖 Usage Guide

### Creating Tickets (Orders)

1. Navigate to **"Create Ticket"** tab
2. Select store and optionally a customer
3. Add menu items with quantities
4. Choose payment method (cash or card)
5. Submit to create ticket
6. Observe:
   - SQL statements logged (BEGIN, INSERT, COMMIT)
   - ERD nodes highlighting affected tables
   - Transaction confirmation

### Running Business Queries

1. Navigate to **"Run Queries"** tab
2. Click any query button (Q1-Q5)
3. View results in formatted table
4. For Q4: automatically displays line chart

### Browsing Database Tables

1. Navigate to **"Browse Data"** tab
2. Select table from dropdown
3. View data with pagination
4. Column headers show PK/FK indicators

### Visualizing ERD

1. Switch to **"ERD View"** in right panel
2. Interactive network graph shows:
   - All tables as nodes (color-coded by type)
   - Foreign key relationships as edges
   - Row counts per table
3. Click/hover nodes for interaction
4. Zoom and pan controls

## 🔧 Technical Stack

### Database
- **MySQL 8.0**: Relational database
- **InnoDB**: Storage engine with transaction support

### Backend
- **Node.js**: JavaScript runtime
- **Express**: Web framework
- **mysql2**: MySQL driver with promise support
- **dotenv**: Environment configuration
- **cors**: Cross-origin resource sharing

### Frontend
- **Vue 3**: Progressive JavaScript framework
- **Vite**: Fast build tool and dev server
- **Axios**: HTTP client
- **vis-network**: Interactive ERD visualization
- **Chart.js**: Revenue/profit line charts

## 📝 Academic Deliverables

This project fulfills all assignment requirements:

✅ **ERD in MySQL Workbench** (.mwb file with ERD-Documentation.md)  
✅ **DDL Script** (ddl.sql with complete schema)  
✅ **DML Sample Data** (dml_inserts.sql with 12 months of data)  
✅ **5 Business Queries** (queries.sql with Q1-Q5 + bonus queries)  
✅ **Model Explanation** (ERD-Documentation.md with normalization decisions)  
✅ **Interactive Platform** (Full-stack web application)  
✅ **Real-Time Visualization** (ERD highlighting + SQL logging)

## 🎨 Interactive Platform Features

### Split-Screen Interface

**Left Panel - Action Panel**:
- Create Ticket: POS-style order entry
- Run Queries: Execute Q1-Q5
- Browse Data: View all tables

**Right Panel - Visualization Panel**:
- ERD View: Interactive database schema
- SQL Log: Real-time statement tracking
- Analytics: Revenue/profit charts

### Real-Time Database Visualization

When a ticket is created:
1. Transaction begins (BEGIN)
2. INSERT statements execute sequentially
3. Affected tables highlight in ERD
4. SQL log displays each statement
5. Transaction commits (COMMIT)
6. Success message with ticket number

### Analytics Dashboard

- Line chart with dual Y-axis (revenue + profit)
- Summary cards with totals and margins
- Interactive tooltips with formatted values
- Responsive design for different screens

## 🧪 Testing

### Manual Testing Checklist

- [ ] Database setup completes without errors
- [ ] Backend starts and connects to MySQL
- [ ] Frontend loads with header stats
- [ ] Create ticket flow works end-to-end
- [ ] All 5 queries execute and return data
- [ ] Table browser displays all tables
- [ ] ERD renders with all nodes and edges
- [ ] SQL log shows transaction statements
- [ ] Q4 chart displays correctly
- [ ] Error handling works (try invalid input)

## 📈 Sample Data

The system includes strategic sample data:

- **12 months** of tickets (Dec 2023 - Nov 2024)
- **81 tickets** across 5 store locations
- **300+ ticket items** with varied quantities
- **10 ZIP codes** for geographic analysis
- **22 menu items** across 6 categories
- **Realistic pricing** for profit calculations
- **Mixed payment methods** (30% cash, 70% cards)

## 🔐 Security Considerations

- Input validation on all forms
- SQL injection prevention (parameterized queries)
- CORS configuration for API access
- Environment variables for sensitive data
- No authentication (not required for assignment)

## 🐛 Troubleshooting

### Database Connection Issues
- Verify MySQL is running: `mysql.server status`
- Check credentials in backend/.env
- Ensure FASTFOOD_OP database exists

### Backend Won't Start
- Check if port 3001 is available
- Run `npm install` to ensure dependencies
- Look for errors in console output

### Frontend Shows Errors
- Ensure backend is running first
- Check browser console for details
- Verify API URL in api.js

### ERD Not Rendering
- Check vis-network library loaded
- Open browser console for errors
- Try refreshing the page

### Queries Return No Data
- Verify sample data was loaded (dml_inserts.sql)
- Check ticket dates are recent enough for Q4
- Run verification queries in queries.sql

## 📚 Course Concepts Demonstrated

1. **Operational vs Data Warehouse**: Operational OLTP database design
2. **Transactions**: BEGIN/COMMIT/ROLLBACK for consistency
3. **Data Modeling**: Entities, attributes, domains, PK/FK, cardinality
4. **Normalization**: 1NF, 2NF, 3NF with lookup tables
5. **Surrogate Keys**: Auto-increment IDs where needed
6. **Composite Keys**: TICKET_ITEM with (TICKET_ID, NUMSEQ)
7. **Many-to-Many**: Resolved through bridge tables
8. **MySQL Workbench**: Schema creation, ERD, synchronization
9. **SQL**: DDL, DML, SELECT with JOINs, GROUP BY, aggregates
10. **Business Intelligence**: Analytical queries for decision support

## 👥 Contributing

This is an academic project. For improvements:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is for educational purposes as part of a SQL-Based Data Architectures course.

## 🙏 Acknowledgments

- Course instructor for the IE Grocery Store reference model
- MySQL Workbench for ERD design tools
- vis.js community for network visualization
- Chart.js for beautiful data visualization

## 📧 Contact

For questions about this project, please refer to the course materials or contact the development team.

---

**Built with ❤️ for SQL-Based Data Architectures Course**

