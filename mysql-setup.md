# MySQL Installation and Setup Guide

## Step 1: Install MySQL on macOS

```bash
# Install MySQL using Homebrew
brew install mysql

# Start MySQL service
brew services start mysql

# Secure your MySQL installation (optional but recommended)
mysql_secure_installation
```

## Step 2: Create the Database Schema

```bash
# Login to MySQL
mysql -u root -p

# Or if no password is set yet:
mysql -u root
```

Then run these commands in the MySQL shell:

```sql
-- Create the database schema
CREATE DATABASE IF NOT EXISTS FASTFOOD_OP CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the schema
USE FASTFOOD_OP;

-- Show the database was created
SHOW DATABASES;
```

## Step 3: Create a Database User (Optional but Recommended)

```sql
-- Create a user for the application
CREATE USER 'fastfood_user'@'localhost' IDENTIFIED BY 'fastfood_pass123';

-- Grant privileges
GRANT ALL PRIVILEGES ON FASTFOOD_OP.* TO 'fastfood_user'@'localhost';

-- Apply changes
FLUSH PRIVILEGES;
```

## Step 4: Verify Connection

```bash
# Test connection with the new user
mysql -u fastfood_user -p FASTFOOD_OP
# Enter password: fastfood_pass123
```

## Connection Details for Backend

- **Host:** localhost
- **Port:** 3306 (default)
- **Database:** FASTFOOD_OP
- **Username:** fastfood_user (or root)
- **Password:** fastfood_pass123 (or your root password)

## Next Steps

After MySQL is installed and the schema is created:
1. Run `ddl.sql` to create all tables
2. Run `dml_inserts.sql` to populate sample data
3. Start the backend server
4. Launch the frontend application

