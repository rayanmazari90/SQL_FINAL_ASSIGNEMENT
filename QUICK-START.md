# 🚀 Quick Start Guide

## What Has Been Created

A complete fast-food restaurant database system with:

✅ **12 normalized database tables** (MySQL schema)  
✅ **Sample data** covering 12 months (81 tickets, 300+ items)  
✅ **5 business intelligence queries** (Q1-Q5 + bonus queries)  
✅ **RESTful API backend** (Node.js + Express)  
✅ **Interactive web frontend** (Vue.js with real-time visualization)  
✅ **Complete documentation** (ERD, report, setup guides)

## 📁 Project Files Overview

```
GROUP PROJECT/
├── mysql-setup.md           # Step-by-step MySQL setup
├── ERD-Documentation.md     # Complete data model explanation
├── ddl.sql                  # Database schema (CREATE TABLE)
├── dml_inserts.sql         # Sample data (INSERT statements)
├── queries.sql              # 5 queries + bonus analytics
├── REPORT.md                # Academic report (convert to PDF)
├── README.md                # Main documentation
├── backend/                 # Node.js API
└── frontend/                # Vue.js web app
```

## 🎯 To Run the Complete System (3 Steps)

### Step 1: Setup Database (5 minutes)

```bash
# Install MySQL (macOS)
brew install mysql
brew services start mysql

# Create database
mysql -u root -p

# In MySQL shell:
CREATE DATABASE FASTFOOD_OP;
USE FASTFOOD_OP;

# Load schema and data
source ddl.sql;
source dml_inserts.sql;

# Verify
SELECT COUNT(*) FROM TICKET;  -- Should show 81 rows
```

### Step 2: Start Backend (2 minutes)

```bash
cd backend
npm install

# Create .env file
cp .env.example .env

# Edit .env (if needed) with your MySQL credentials
# DB_USER=root
# DB_PASSWORD=your_password
# DB_NAME=FASTFOOD_OP

# Start server
npm run dev
```

**✓ Backend should be running on http://localhost:3001**

### Step 3: Start Frontend (2 minutes)

```bash
cd frontend
npm install

# Start dev server
npm run dev
```

**✓ Open http://localhost:5173 in your browser**

## ✨ Try These Features

### 1. Create a Ticket (POS)
- Go to **"Create Ticket"** tab
- Select: Store #1, any customer
- Add items: Classic Burger (qty: 2), French Fries (qty: 2)
- Payment: Credit Card → Visa
- Click **"Create Ticket"**
- 🎉 Watch the SQL log and ERD highlight!

### 2. Run Queries
- Switch to **"Run Queries"** tab
- Click **"Top 3 Favorite Dishes"**
- See results: Classic Burger, French Fries, Coca-Cola
- Try **"Revenue & Profit - Last 12 Months"**
- Auto-switches to Analytics view with chart 📊

### 3. Browse Data
- Switch to **"Browse Data"** tab
- Select "TICKET" from dropdown
- See all 81 tickets with pagination
- Try other tables: MENU_ITEM, PAYMENT, etc.

### 4. View ERD
- Switch to **"ERD View"** in right panel
- Interactive database schema visualization
- Color-coded by table type
- Shows row counts
- Create a ticket and watch tables highlight!

## 📊 Run Queries Directly in MySQL

```bash
mysql -u root -p FASTFOOD_OP

# Q1: Top 3 favorite dishes
SELECT m.MENU_ITEM_NAME, SUM(ti.QUANTITY) as TOTAL
FROM TICKET_ITEM ti
JOIN MENU_ITEM m ON ti.MENU_ITEM_ID = m.MENU_ITEM_ID
GROUP BY m.MENU_ITEM_ID
ORDER BY TOTAL DESC
LIMIT 3;

# Q2: Revenue by payment method
SELECT 
  CASE WHEN pt.PAYMENT_TYPE_NAME = 'Cash' THEN 'Cash'
       ELSE ct.CARD_TYPE_NAME END AS METHOD,
  SUM(p.AMOUNT) AS REVENUE
FROM PAYMENT p
JOIN PAYMENT_TYPE pt ON p.PAYMENT_TYPE_ID = pt.PAYMENT_TYPE_ID
LEFT JOIN CARD_TYPE ct ON p.CARD_TYPE_ID = ct.CARD_TYPE_ID
GROUP BY METHOD
ORDER BY REVENUE DESC;

# Q3: Average ticket
SELECT AVG(TOTAL_ORDER) as AVG_TICKET FROM TICKET;
```

## 📝 For Your Assignment Submission

### Required Files:
1. ✅ **ddl.sql** - Database schema
2. ✅ **dml_inserts.sql** - Sample data
3. ✅ **queries.sql** - All 5 queries
4. ✅ **ERD-Documentation.md** - Model explanation
5. ✅ **REPORT.md** - Convert to PDF for submission

### To Generate PDF from REPORT.md:
```bash
# Option 1: Using pandoc
pandoc REPORT.md -o REPORT.pdf

# Option 2: Using a markdown editor
# Open REPORT.md in Typora/MarkText and export to PDF

# Option 3: Online converter
# Upload REPORT.md to markdown-to-pdf.com
```

### MySQL Workbench ERD (.mwb file):
To create the .mwb file (required by assignment):

1. Open MySQL Workbench
2. Database → Reverse Engineer
3. Connect to FASTFOOD_OP database
4. Select all tables → Execute
5. File → Save Model As → `fastfood_op.mwb`

## 🎓 What This Demonstrates

### Course Concepts:
- ✅ Operational vs DW (OLTP design)
- ✅ Transactions (BEGIN/COMMIT/ROLLBACK)
- ✅ Data modeling (entities, attributes, PK/FK)
- ✅ Normalization (1NF/2NF/3NF)
- ✅ Surrogate keys (CUSTOMER_ID, etc.)
- ✅ Composite keys (TICKET_ITEM)
- ✅ Lookup tables (PAYMENT_TYPE, etc.)
- ✅ Foreign key constraints
- ✅ Business intelligence queries
- ✅ JOINs, GROUP BY, aggregates

### Beyond Assignment:
- ✅ Full-stack web application
- ✅ Real-time visualization
- ✅ Interactive ERD with vis.js
- ✅ SQL logging
- ✅ Revenue/profit charting
- ✅ Professional documentation

## 🆘 Troubleshooting

### Problem: Backend won't start
**Solution**: 
- Check MySQL is running: `mysql.server status`
- Verify .env credentials match your MySQL setup
- Try: `mysql -u root -p FASTFOOD_OP` to test connection

### Problem: Frontend shows "Backend connection error"
**Solution**:
- Ensure backend is running on port 3001
- Check: `curl http://localhost:3001/health`
- Browser console (F12) will show specific error

### Problem: Queries return no data
**Solution**:
- Verify sample data loaded: `SELECT COUNT(*) FROM TICKET;`
- Should show 81 rows
- Re-run: `source dml_inserts.sql;`

### Problem: ERD not displaying
**Solution**:
- Check browser console (F12) for errors
- Ensure vis-network loaded: look for 404 errors
- Try refreshing the page

## 📚 Documentation Structure

- **README.md**: Project overview and main docs
- **REPORT.md**: Academic report with model explanation and query results
- **ERD-Documentation.md**: Detailed entity descriptions and relationships
- **mysql-setup.md**: MySQL installation guide
- **backend/README.md**: API documentation
- **frontend/README.md**: Frontend usage guide

## 🎯 Testing Checklist

Before submitting, verify:

- [ ] MySQL database created with all 12 tables
- [ ] Sample data loaded (81 tickets)
- [ ] All 5 queries execute without errors
- [ ] Backend starts and connects to MySQL
- [ ] Frontend loads and displays header stats
- [ ] Can create a new ticket via web UI
- [ ] ERD displays with all tables
- [ ] SQL log shows transaction statements
- [ ] Q4 chart renders correctly
- [ ] .mwb file generated from MySQL Workbench

## 💡 Tips

1. **Use MySQL Workbench** for visual ERD (required for assignment)
2. **Screenshot everything** for your report (ticket creation, query results, ERD, chart)
3. **Test queries in MySQL first** before using web interface
4. **Read REPORT.md** - it explains the model in detail
5. **Backend must run first** - frontend depends on it

## 🎉 Success!

If you see:
- ✅ Header stats showing total orders and revenue
- ✅ Can create tickets and see SQL log
- ✅ All queries return results
- ✅ ERD displays with highlighting
- ✅ Q4 chart shows revenue/profit lines

**You're ready to submit!** 🚀

## 📞 Need Help?

1. Check **README.md** for detailed docs
2. Review **REPORT.md** for model explanation
3. Read **ERD-Documentation.md** for table details
4. Look at **backend/README.md** for API docs
5. See **frontend/README.md** for UI usage

---

**Total Setup Time: ~10 minutes**  
**Features: Complete database system + interactive platform**  
**Assignment Requirements: ✅ All met + exceeded**

