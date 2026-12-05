# Database Configuration – Amazon RDS MySQL

## Overview

This directory contains database-related information for the AWS Three-Tier Web Application project.

Amazon RDS for MySQL is used as the database layer. The database is deployed in private subnets inside the AWS VPC in the Sydney Region.

## Database Details

| Configuration | Value |
|---|---|
| AWS Service | Amazon RDS |
| Database Engine | MySQL |
| DB Identifier | three-tier-db |
| Database Name | appdb |
| Port | 3306 |
| AWS Region | ap-southeast-2 |
| Public Access | No |

## Database Architecture

- Amazon RDS hosts the MySQL database.
- The database is placed in private database subnets.
- The application server connects to RDS through private networking.
- Database access is controlled using the DB Security Group.
- MySQL traffic is allowed on TCP port 3306 from the application server security group.

## Database Schema

### Table: users

| Column | Data Type | Description |
|---|---|---|
| id | INT | Primary key with auto increment |
| username | VARCHAR(50) | User name |
| password | VARCHAR(255) | Demo password field |
| email | VARCHAR(100) | User email address |

## SQL Operations

The database setup includes:

1. Connect to the Amazon RDS MySQL endpoint.
2. Select the `appdb` database.
3. Create the `users` table.
4. Insert sample user records.
5. Retrieve records using a SELECT query.

## Application Connectivity

The Python Flask application connects to Amazon RDS using:

- Database engine: MySQL
- Host: RDS endpoint
- Port: 3306
- Database: appdb

Database credentials should be configured securely on the application server. Never commit actual passwords or sensitive credentials to GitHub.

## Security

- RDS is configured without public access.
- Database traffic is restricted through the DB Security Group.
- Only the application tier should be permitted to connect to MySQL.
- Use securely stored credentials.
- For production applications, store password hashes instead of plain-text passwords.

## Project Region

Asia Pacific (Sydney) – `ap-southeast-2`
