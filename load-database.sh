#!/bin/bash

# Load Database Script
# This script loads the DDL and DML into MySQL

echo "🗄️  Loading Fast-Food Database..."
echo ""

# Prompt for MySQL password
echo "Enter your MySQL root password (or press Enter if no password):"
read -s MYSQL_PASSWORD

echo ""
echo "📊 Creating tables (DDL)..."

if [ -z "$MYSQL_PASSWORD" ]; then
    mysql -u root FASTFOOD_OP < ddl.sql
else
    mysql -u root -p"$MYSQL_PASSWORD" FASTFOOD_OP < ddl.sql
fi

if [ $? -eq 0 ]; then
    echo "✅ Tables created successfully!"
else
    echo "❌ Error creating tables"
    exit 1
fi

echo ""
echo "📝 Inserting sample data (DML)..."

if [ -z "$MYSQL_PASSWORD" ]; then
    mysql -u root FASTFOOD_OP < dml_inserts.sql
else
    mysql -u root -p"$MYSQL_PASSWORD" FASTFOOD_OP < dml_inserts.sql
fi

if [ $? -eq 0 ]; then
    echo "✅ Sample data loaded successfully!"
else
    echo "❌ Error loading sample data"
    exit 1
fi

echo ""
echo "🔍 Verifying database..."

if [ -z "$MYSQL_PASSWORD" ]; then
    mysql -u root FASTFOOD_OP -e "SELECT 'Database Status' as INFO, COUNT(*) as TOTAL_TABLES FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'FASTFOOD_OP'; SELECT TABLE_NAME, TABLE_ROWS as ROWS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'FASTFOOD_OP' AND TABLE_ROWS > 0 ORDER BY TABLE_NAME;"
else
    mysql -u root -p"$MYSQL_PASSWORD" FASTFOOD_OP -e "SELECT 'Database Status' as INFO, COUNT(*) as TOTAL_TABLES FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'FASTFOOD_OP'; SELECT TABLE_NAME, TABLE_ROWS as ROWS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'FASTFOOD_OP' AND TABLE_ROWS > 0 ORDER BY TABLE_NAME;"
fi

echo ""
echo "✨ Database setup complete!"
echo ""
echo "Next steps:"
echo "1. Update backend/.env with your MySQL password if needed"
echo "2. Backend should be running on http://localhost:3001"
echo "3. Frontend should be running on http://localhost:5173"
echo "4. Open http://localhost:5173 in your browser"

