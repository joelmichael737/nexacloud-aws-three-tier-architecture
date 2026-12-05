# Backend – NEXACLOUD Three-Tier Architecture

## Overview

This directory contains the Python Flask backend application used in the NEXACLOUD AWS Three-Tier Architecture project.

The backend handles API requests from the frontend and communicates with the Amazon RDS MySQL database hosted in the AWS Sydney region.

## Technologies Used

- Python 3
- Flask
- Flask-CORS
- MySQL Connector
- Gunicorn
- Amazon RDS – MySQL

## Application File Structure

```text
backend/
├── app.py
├── requirements.txt
└── README.md
```

## Database Configuration

The backend connects to an Amazon RDS MySQL database.

- AWS Region: Asia Pacific (Sydney)
- Region Code: ap-southeast-2
- Database Engine: MySQL
- Database Name: projectDB

Database credentials are configured using environment variables and are not stored in the source code.

## API Endpoint

| Method | Endpoint | Description |
|---|---|---|
| GET | /login | Retrieves the first user record from the database |

**Note:** This is a demonstration endpoint and does not implement full user authentication.

## Installation

Install the required Python packages:

```bash
pip3 install -r requirements.txt
```

## Environment Variables

Configure the following variables on the application server:

```bash
export DB_HOST="your-rds-endpoint"
export DB_USER="your-database-username"
export DB_PASSWORD="your-database-password"
export DB_NAME="projectDB"
```

## Run the Application

```bash
python3 app.py
```

The Flask application runs on port 5000.

## Production Deployment

Gunicorn can be used to run the Flask application in a production environment:

```bash
gunicorn --bind 0.0.0.0:5000 app:app
```

## Security

- Database credentials are not committed to GitHub.
- Database access is restricted through AWS Security Groups.
- The database is hosted in private subnets.
- Frontend access is restricted through CORS configuration.
