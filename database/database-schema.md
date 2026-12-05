# Database Schema – NEXACLOUD AWS Three-Tier Project

## Overview

This document describes the MySQL database table used by the NEXACLOUD Three-Tier Web Application.

- **Database:** `appdb`
- **Database engine:** Amazon RDS for MySQL
- **AWS Region:** Asia Pacific (Sydney) – `ap-southeast-2`
- **Connection port:** `3306`
- **Table:** `users`

## Table: `users`

| Column | Data type | Constraints | Description |
|---|---|---|---|
| `id` | `INT` | Primary key, AUTO_INCREMENT | Unique user record identifier |
| `username` | `VARCHAR(50)` | NOT NULL | User name |
| `password` | `VARCHAR(255)` | NOT NULL | Password-hash field; do not store plain-text passwords |
| `email` | `VARCHAR(100)` | NOT NULL | User email address |

## SQL Definition

```sql
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL
);
```

## Relationships

The supplied SQL script does not define any foreign-key relationships.

## Security Notes

- Keep the RDS database private.
- Allow MySQL TCP port `3306` only from the application server's security group.
- Do not commit database passwords, access keys, or real user credentials to GitHub.
- Store password hashes rather than plain-text passwords in a real application.

## Related File

- [`commands.sql`](commands.sql) – database and table creation, demo inserts, and SELECT statements.

## Important

The uploaded SQL file used `projectdb`, while the project notes and Flask configuration identify the database as `appdb`. This prepared version uses `appdb` for consistency with the application configuration. Confirm the actual database name in RDS before executing the script.
