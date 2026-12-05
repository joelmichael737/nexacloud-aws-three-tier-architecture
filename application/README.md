
# Application – NEXACLOUD AWS Three-Tier Architecture

## Overview

This directory contains the frontend and backend components of the NEXACLOUD AWS Three-Tier Web Application.

The application follows a three-tier architecture, separating the presentation layer from the application layer and database layer.

## Application Architecture

The application consists of the following components:

### 1. Frontend

The frontend provides the user interface and project information.

**Technologies:**
- HTML5
- CSS3
- JavaScript

**Location:** `frontend/`

### 2. Backend

The backend handles API requests and communicates with the Amazon RDS MySQL database.

**Technologies:**
- Python
- Flask
- Flask-CORS
- MySQL Connector
- Gunicorn

**Location:** `backend/`

### 3. Database

The application uses Amazon RDS with MySQL as its database service.

**AWS Region:** Asia Pacific (Sydney) – `ap-southeast-2`

## Directory Structure

```text
application/
│
├── frontend/
│   ├── assets/
│   ├── diagrams/
│   ├── index.html
│   ├── styles.css
│   ├── script.js
│   └── README.md
│
├── backend/
│   ├── app.py
│   ├── requirements.txt
│   └── README.md
│
└── README.md
```

## Application Workflow

1. Users access the frontend through the web browser.
2. The frontend communicates with the backend API.
3. The Flask backend processes API requests.
4. The backend connects to the Amazon RDS MySQL database.
5. Database results are returned to the frontend through the API.

## Deployment Environment

- Frontend: Amazon EC2 Web Server
- Backend: Amazon EC2 Application Server
- Database: Amazon RDS MySQL
- AWS Region: Sydney (`ap-southeast-2`)

## Project Objective

To demonstrate the deployment and integration of frontend, backend, and database components using AWS Three-Tier Architecture.
