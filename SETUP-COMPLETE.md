# ⚙️ Setup Status & Next Steps

## ✅ What's Been Done

1. ✅ **Backend Dependencies Installed** - All npm packages ready
2. ✅ **Frontend Dependencies Installed** - Vue.js and all libraries ready
3. ✅ **Backend .env Created** - Configuration file ready
4. ⏳ **Backend Server Started** - Running in background (check status below)
5. ⏳ **Frontend Server Started** - Running in background (check status below)

## ❗ Action Required: Load Database

You need to run the database scripts with your MySQL password. I've created a helper script for you:

### Option 1: Run the Script (Recommended)

```bash
cd "/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT "
./load-database.sh
```

The script will:
- Ask for your MySQL password
- Load the DDL (create tables)
- Load the DML (insert sample data)
- Verify everything loaded correctly

### Option 2: Manual Commands

If you know your MySQL root password, run:

```bash
cd "/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT "

# Load DDL (replace YOUR_PASSWORD)
mysql -u root -pYOUR_PASSWORD FASTFOOD_OP < ddl.sql

# Load DML
mysql -u root -pYOUR_PASSWORD FASTFOOD_OP < dml_inserts.sql

# Verify
mysql -u root -pYOUR_PASSWORD FASTFOOD_OP -e "SELECT COUNT(*) FROM TICKET;"
```

### Option 3: No Password Setup

If your MySQL root user has no password:

```bash
cd "/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT "
mysql -u root FASTFOOD_OP < ddl.sql
mysql -u root FASTFOOD_OP < dml_inserts.sql
```

## 🔍 Check Server Status

### Check Backend (should show API info):
```bash
curl http://localhost:3001/health
```

Expected output:
```json
{"status":"ok","timestamp":"...","service":"Fast-Food Restaurant API"}
```

### Check Frontend (should show Vite output):
Open your browser to: **http://localhost:5173**

## 🐛 If Servers Aren't Running

### Restart Backend:
```bash
cd "/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT /backend"
npm run dev
```

### Restart Frontend:
```bash
cd "/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT /frontend"
npm run dev
```

## ⚙️ Update Backend Password (If Needed)

If your MySQL root password is not empty, edit:

```bash
"/Users/rayane/Desktop/MASTER DATA /sql2/GROUP PROJECT /backend/.env"
```

Change this line:
```
DB_PASSWORD=
```

To:
```
DB_PASSWORD=your_mysql_password
```

Then restart the backend.

## ✅ Verification Checklist

After loading the database, verify:

- [ ] Database has 12 tables
- [ ] TICKET table has 81 rows
- [ ] Backend responds at http://localhost:3001/health
- [ ] Frontend loads at http://localhost:5173
- [ ] Frontend shows header stats (Total Orders, Total Revenue)
- [ ] Can create a new ticket via the web UI

## 🎯 Once Everything Works

### Test the System:

1. **Open Browser**: http://localhost:5173
2. **Create Ticket Tab**:
   - Select Store: "Fast Bites Manhattan"
   - Add Item: "Classic Burger" (qty: 2)
   - Add Item: "French Fries" (qty: 2)
   - Payment: Credit Card → Visa
   - Click "Create Ticket"
3. **Watch the Visualization**:
   - SQL Log shows BEGIN, INSERT statements, COMMIT
   - ERD highlights affected tables
   - Success message appears

4. **Run Queries Tab**:
   - Click "Top 3 Favorite Dishes"
   - See results table
   - Try "Revenue & Profit - Last 12 Months"
   - Chart should display

5. **Browse Data Tab**:
   - Select "TICKET" table
   - See all 81 tickets listed

## 📚 Documentation

- **README.md** - Complete project overview
- **REPORT.md** - Academic report (convert to PDF for submission)
- **QUICK-START.md** - Quick setup guide
- **ERD-Documentation.md** - Database model details

## 🆘 Troubleshooting

### MySQL Password Error?
- Run: `./load-database.sh` and enter your password when prompted
- Or edit `backend/.env` with your password

### Backend Won't Connect?
- Edit `backend/.env` with correct password
- Restart: `cd backend && npm run dev`

### Frontend Shows "Backend Error"?
- Ensure backend is running on port 3001
- Check: `curl http://localhost:3001/health`

### No Data in Queries?
- Run the database loading script first
- Verify: `mysql -u root -p FASTFOOD_OP -e "SELECT COUNT(*) FROM TICKET;"`
- Should show 81 rows

## 🎉 Success Indicators

You'll know everything works when:

1. ✅ Browser loads http://localhost:5173
2. ✅ Header shows statistics (Total Orders: 81, etc.)
3. ✅ Can create tickets and see SQL log
4. ✅ All queries return data
5. ✅ ERD displays with all tables
6. ✅ Q4 shows revenue/profit chart

---

**Ready to submit?** Make sure to:
1. Generate .mwb file from MySQL Workbench (Database → Reverse Engineer)
2. Convert REPORT.md to PDF
3. Include all SQL files (ddl.sql, dml_inserts.sql, queries.sql)

