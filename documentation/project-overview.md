# NEXACLOUD – AWS Three-Tier Web Application

## 1. Project Overview

NEXACLOUD is an AWS-based Three-Tier Web Application designed to demonstrate the deployment of a web application using cloud infrastructure.

The project separates the application into three independent layers: Presentation, Application, and Database. Each layer is deployed and configured using appropriate AWS services.

## 2. Project Objectives

- Implement a Three-Tier Architecture using AWS.
- Configure a Virtual Private Cloud (VPC).
- Separate public and private network resources.
- Deploy frontend and backend components on Amazon EC2.
- Configure Amazon RDS for MySQL.
- Implement load balancing between application layers.
- Configure domain access and HTTPS security.
- Establish secure communication between application components.

## 3. AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Network isolation |
| Amazon EC2 | Hosting frontend and backend |
| Amazon RDS | MySQL database |
| Application Load Balancer | Distributing application traffic |
| Internet Gateway | Internet connectivity for public resources |
| NAT Gateway | Outbound internet access for private resources |
| Route 53 | DNS and domain routing |
| AWS Certificate Manager | SSL/TLS certificate management |

## 4. Technologies Used

- HTML
- CSS
- JavaScript
- Python
- Flask
- MySQL
- Apache HTTP Server

## 5. AWS Region

**Asia Pacific (Sydney) – ap-southeast-2**

## 6. Application Architecture

The application consists of three layers:

### Presentation Tier
The frontend is hosted on a public Amazon EC2 instance using Apache HTTP Server. It handles user interactions and displays the application interface.

### Application Tier
The backend is developed using Python Flask and deployed on a private Amazon EC2 instance. It processes application requests and communicates with the database.

### Database Tier
Amazon RDS for MySQL stores the application's data and is deployed within private database subnets.

## 7. Network Design

- VPC CIDR: `10.0.0.0/16`
- Two public subnets
- Two private application subnets
- Two private database subnets
- Internet Gateway
- NAT Gateway
- Public and private route tables

## 8. Project Outcome

The project demonstrates how to deploy a web application using AWS Three-Tier Architecture with network separation, load balancing, database integration, and HTTPS configuration.

**Project Domain:** https://three-tier.joelcloud.co.in

**GitHub Repository:** https://github.com/joelmichael737/nexacloud-aws-three-tier-architecture
