-- Grant all privileges to root user on localhost
-- Run this in MySQL as a user with GRANT privileges (usually root or admin)

-- First, make sure the user exists and has a password set
ALTER USER 'root'@'localhost' IDENTIFIED BY 'pk1331';

-- Grant all privileges on all databases
GRANT ALL PRIVILEGES ON *.* TO 'root'@'localhost' WITH GRANT OPTION;

-- Grant privileges specifically on the user_db database
GRANT ALL PRIVILEGES ON user_db.* TO 'root'@'localhost';

-- If user_db doesn't exist, create it first
CREATE DATABASE IF NOT EXISTS user_db;

-- Flush privileges to apply changes
FLUSH PRIVILEGES;

-- Verify privileges
SHOW GRANTS FOR 'root'@'localhost';

