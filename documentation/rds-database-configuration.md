# RDS Database Configuration – NEXACLOUD

## 1. Overview

This document explains the Amazon Relational Database Service (Amazon RDS) configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

Amazon RDS for MySQL is used to store and manage application data.

## 2. RDS Configuration

| Property | Configuration |
|---|---|
| AWS Service | Amazon RDS |
| Database Engine | MySQL |
| DB Identifier | `three-tier-db` |
| Database Name | `appdb` |
| Port | `3306` |
| AWS Region | `ap-southeast-2` |
| Deployment | Private Database Subnets |

## 3. Database Network Configuration

The RDS instance is deployed within the VPC using a DB Subnet Group.

The DB Subnet Group contains the two private database subnets:

- DB-Private-1 – `10.0.5.0/24`
- DB-Private-2 – `10.0.6.0/24`

The database is configured for private network access and is not intended to be publicly accessible.

## 4. Database Structure

**Database Name:** `appdb`

**Table Name:** `users`

| Column | Data Type | Description |
|---|---|---|
| id | INT | Primary key with auto-increment |
| username | VARCHAR(50) | User's username |
| password | VARCHAR(255) | User password field |
| email | VARCHAR(100) | User email address |

## 5. Database Connectivity

The private application server connects to the RDS MySQL database using:

- RDS endpoint
- Database username
- Database password
- Database name
- MySQL port `3306`

The application uses the MySQL Connector for Python to establish database connectivity.

Database credentials should be configured through environment variables.

## 6. Security Configuration

- RDS is deployed in private database subnets.
- Public accessibility is disabled.
- The database security group allows inbound MySQL traffic on port `3306` from the application server's security group.
- Database credentials are not stored in public source code.
- Access is restricted to authorized application resources.

## 7. SQL Scripts

The `database/` folder contains the SQL scripts and database documentation.

| File | Purpose |
|---|---|
| `commands.sql` | Database and table creation, demo records, and SQL queries |
| `database-schema.md` | Database structure and column details |
| `README.md` | Database folder documentation |

## 8. Database Testing

Database connectivity can be tested from the application server using the MySQL client or the Python application.

Basic SQL query:

```sql
USE appdb;

SELECT id, username, email
FROM users;
```

## 9. Security Best Practices

- Never upload actual database passwords to GitHub.
- Use securely hashed passwords for real user authentication.
- Restrict database access through Security Groups.
- Keep the database in private subnets.
- Use environment variables for application database credentials.

## 10. Conclusion

Amazon RDS for MySQL provides the database layer for the NEXACLOUD Three-Tier Web Application.

The private database deployment and restricted security group access help protect application data and control communication between the application and database tiers.
