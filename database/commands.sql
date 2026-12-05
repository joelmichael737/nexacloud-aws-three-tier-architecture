-- NEXACLOUD AWS Three-Tier Project
-- Database: appdb
-- Engine: Amazon RDS for MySQL
-- Region: ap-southeast-2 (Sydney)
--
-- IMPORTANT: Demo data only. Never commit real credentials to GitHub.

SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS appdb;

USE appdb;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL
);

-- Demo records only; replace with securely generated password hashes
-- when implementing real authentication.
INSERT INTO users (username, password, email)
VALUES
    ('demo_user_1', 'REPLACE_WITH_DEMO_PASSWORD_HASH', 'demo1@example.com'),
    ('demo_user_2', 'REPLACE_WITH_DEMO_PASSWORD_HASH', 'demo2@example.com'),
    ('demo_user_3', 'REPLACE_WITH_DEMO_PASSWORD_HASH', 'demo3@example.com');

SELECT id, username, email FROM users;
