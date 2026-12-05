# Database – NEXACLOUD AWS Three-Tier Architecture

## Overview

This folder contains the database configuration and SQL scripts used in the NEXACLOUD AWS Three-Tier Web Application project.

The application uses **Amazon RDS for MySQL** as its database service. The database is deployed in private database subnets within the AWS VPC.

## Database Configuration

| Property | Details |
|---|---|
| Database Service | Amazon RDS |
| Database Engine | MySQL |
| DB Identifier | `three-tier-db` |
| Database Name | `appdb` |
| Port | `3306` |
| AWS Region | Asia Pacific (Sydney) – `ap-southeast-2` |
| Deployment | Private Subnets |

## Database Structure

### Database: `appdb`

### Table: `users`

| Column | Data Type | Description |
|---|---|---|
| id | INT | Primary key with auto-increment |
| username | VARCHAR(50) | User's username |
| password | VARCHAR(255) | User password field |
| email | VARCHAR(100) | User email address |

## Files in This Folder

- **`commands.sql`** – SQL commands for database creation, table creation, inserting demo records, and retrieving records.
- **`database-schema.md`** – Documentation of the database structure, table, and columns.

## Database Connectivity

The private application server connects to the Amazon RDS MySQL database using the database endpoint and configured credentials.

The database security group allows MySQL traffic on port `3306` only from the application server's security group.

## Security

- The RDS database is deployed in private subnets.
- Public access is disabled.
- Database access is restricted through security groups.
- Database credentials are configured separately from the application source code.
- Passwords should be securely hashed in a real application.
- No real database passwords or sensitive credentials should be uploaded to GitHub.

## Important Note

The SQL file contains demo placeholder values. Replace them with suitable demo data only when needed. Never upload production credentials or real user passwords to a public repository.
