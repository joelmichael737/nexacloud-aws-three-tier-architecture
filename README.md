# AWS Three-Tier Web Application Architecture

## Project Overview

This project demonstrates the implementation of a Three-Tier Web Application Architecture using Amazon Web Services (AWS).

The architecture separates the application into three independent layers: Presentation, Application, and Database. It is designed to provide better security, scalability, and maintainability.

**AWS Region:** Asia Pacific (Sydney) – `ap-southeast-2`

**Live Project:** https://three-tier.joelcloud.co.in

## Architecture Overview

![AWS Three-Tier VPC Architecture](architecture/AWS_Three_Tier_VPC_Architecture.png)

## Architecture Components

### 1. Presentation Layer
- Amazon EC2 Web Server
- Public Application Load Balancer
- Public Subnets
- HTML, CSS and JavaScript

### 2. Application Layer
- Amazon EC2 Application Server
- Internal Application Load Balancer
- Python Flask Application
- Private Application Subnets

### 3. Database Layer
- Amazon RDS
- MySQL Database
- Private Database Subnets

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Network isolation |
| Amazon EC2 | Hosting web and application servers |
| Application Load Balancer | Traffic distribution |
| Amazon RDS | Managed MySQL database |
| NAT Gateway | Outbound internet connectivity for private resources |
| Internet Gateway | Internet connectivity for public resources |
| AWS IAM | Identity and access management |
| Security Groups | Network-level access control |
| Amazon Route 53 | DNS management |
| AWS Certificate Manager | SSL/TLS certificates |

## Technologies Used

- Python
- Flask
- HTML5
- CSS3
- JavaScript
- MySQL

## Repository Structure

```text
nexacloud-aws-three-tier-architecture/
│
├── application/
│   ├── frontend/
│   └── backend/
│
├── architecture/
├── database/
├── documentation/
├── screenshots/
├── scripts/
├── videos/
└── README.md
```

## Application Workflow

1. Users access the application through the domain.
2. The Public Application Load Balancer routes requests to the Web Server.
3. The frontend communicates with the backend through the Internal Application Load Balancer.
4. The Flask application processes requests.
5. The backend connects to the private Amazon RDS MySQL database.
6. The response is returned to the frontend.

## Project Objectives

- Implement AWS Three-Tier Architecture.
- Configure public and private subnets.
- Deploy web and application servers using EC2.
- Configure public and internal load balancers.
- Integrate Amazon RDS MySQL.
- Implement network security using Security Groups.
- Configure domain and HTTPS access.

## Author

Joel Michael

**Project:** AWS Three-Tier Web Application Architecture
