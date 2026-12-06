# Scripts – NEXACLOUD AWS Three-Tier Architecture

## 1. Overview

This folder contains shell scripts used for setting up and configuring the web server, application server, and database connectivity in the NEXACLOUD AWS Three-Tier Web Application project.

These scripts help simplify server setup and reduce repetitive manual configuration tasks.

## 2. Scripts Included

### 1. web-server-setup.sh

**Purpose:** Automates the initial web server setup on the public Amazon EC2 instance.

**Operations:**
- Updates system packages.
- Installs Apache HTTP Server.
- Starts and enables the Apache service.
- Creates a basic test webpage if an index page does not already exist.
- Restarts Apache and checks its service status.

**Technology:** Apache HTTP Server, Bash, Amazon Linux.

### 2. app-server-setup.sh

**Purpose:** Prepares the Python environment on the private application EC2 instance.

**Operations:**
- Updates system packages.
- Installs Python 3 and pip.
- Creates the application directory.
- Creates a Python virtual environment.
- Installs Flask and required backend dependencies.
- Verifies installed Python packages.

**Technology:** Python 3, Flask, Bash, Amazon Linux.

### 3. database-setup.sh

**Purpose:** Installs the MySQL-compatible client and tests connectivity to Amazon RDS.

**Operations:**
- Installs the MariaDB client.
- Checks the database connection configuration.
- Tests connectivity to the Amazon RDS MySQL endpoint.
- Executes the SQL file when it is available.

**Technology:** MySQL, MariaDB Client, Bash, Amazon RDS.

## 3. Folder Structure

```text
scripts/
│
├── README.md
├── web-server-setup.sh
├── app-server-setup.sh
└── database-setup.sh
```

## 4. Execution Instructions

### Step 1: Make Scripts Executable

```bash
chmod +x web-server-setup.sh
chmod +x app-server-setup.sh
chmod +x database-setup.sh
```

### Step 2: Run Web Server Setup

Execute on the public Web EC2 instance:

```bash
./web-server-setup.sh
```

### Step 3: Run Application Server Setup

Execute on the private Application EC2 instance:

```bash
./app-server-setup.sh
```

### Step 4: Run Database Setup

Configure the database environment variables on the application server:

```bash
export DB_HOST="your-rds-endpoint"
export DB_USER="your-database-username"
```

Then execute:

```bash
./database-setup.sh
```

The database password is requested interactively by the MySQL client.

## 5. Prerequisites

- Amazon Linux EC2 instances.
- Appropriate administrative permissions.
- Network connectivity to required package repositories.
- Amazon RDS MySQL instance.
- Correct database endpoint and username.
- Security Group access from the application server to RDS on port `3306`.

## 6. Security Guidelines

- Never hardcode database passwords.
- Never upload AWS access keys or private SSH keys.
- Use environment variables for sensitive configuration.
- Restrict database access using Security Groups.
- Review scripts before execution.
- Use secure password storage and password hashing for real applications.

## 7. Important Notes

- These scripts are intended for Amazon Linux environments.
- The web server script does not overwrite an existing `index.html`.
- The application server script prepares the Python environment but does not automatically deploy or start `app.py`.
- The database script connects to an existing Amazon RDS instance; it does not create an RDS instance.
- Verify all resource configurations before executing the scripts.

## 8. Project Reference

**Project:** NEXACLOUD – AWS Three-Tier Web Application

**AWS Region:** Asia Pacific (Sydney) – `ap-southeast-2`

**Application URL:** https://three-tier.joelcloud.co.in

**GitHub Repository:** https://github.com/joelmichael737/nexacloud-aws-three-tier-architecture
