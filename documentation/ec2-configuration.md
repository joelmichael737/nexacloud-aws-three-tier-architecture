# EC2 Configuration – NEXACLOUD

## 1. Overview

This document explains the Amazon EC2 configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

Amazon EC2 provides the compute resources required to host the frontend web server and backend application server.

## 2. AWS Region

- Region: Asia Pacific (Sydney)
- Region Code: `ap-southeast-2`

## 3. Web Server Configuration

The web server is deployed on an Amazon EC2 instance in the public subnet.

### Purpose

- Hosts the frontend application.
- Serves HTML, CSS, and JavaScript files.
- Handles web requests through the configured web-tier architecture.

### Software Used

- Apache HTTP Server
- HTML
- CSS
- JavaScript

### Deployment

The frontend application files are deployed on the EC2 instance, and Apache HTTP Server is configured to serve the website.

## 4. Application Server Configuration

The backend application is deployed on an Amazon EC2 instance in a private application subnet.

### Purpose

- Processes application requests.
- Runs backend business logic.
- Communicates with the MySQL database.
- Provides backend functionality to the frontend.

### Software Used

- Python 3
- Flask
- Flask-CORS
- MySQL Connector for Python

### Application Configuration

The Flask application is configured to run on port `5000`.

Database connection details are supplied through environment variables rather than hardcoding sensitive credentials in the application source code.

## 5. EC2 Network Configuration

| Component | Web Server | Application Server |
|---|---|---|
| AWS Service | Amazon EC2 | Amazon EC2 |
| Network Placement | Public Subnet | Private Subnet |
| Application | Frontend | Backend |
| Software | Apache | Python Flask |
| Port | HTTP/HTTPS as configured | 5000 |
| Database Access | Not required directly | MySQL through port 3306 |

## 6. Secure Server Access

- EC2 instances use SSH for administrative access.
- The private application server is accessed through the configured secure access method.
- Security Groups restrict access to the required ports.
- Private application resources are not directly exposed to the public internet.

## 7. Application Connectivity

The web tier communicates with the backend through the internal application network.

The backend connects to Amazon RDS for MySQL using the database endpoint and configured credentials.

## 8. Important Security Practices

- Avoid storing passwords in source code.
- Restrict SSH access to trusted sources.
- Allow application traffic only from authorized security groups.
- Keep the backend server in a private subnet.
- Do not expose database credentials in GitHub.

## 9. Conclusion

Amazon EC2 provides the compute infrastructure for the presentation and application layers.

Separating the web server and backend application server into public and private network layers supports the NEXACLOUD Three-Tier Architecture.
