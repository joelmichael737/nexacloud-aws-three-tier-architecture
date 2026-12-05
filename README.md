# NEXACLOUD – AWS Three-Tier Architecture

## Project Overview
NEXACLOUD is an AWS-based Three-Tier Web Application designed to demonstrate a scalable, secure, and highly available cloud architecture.

The application separates the frontend, application, and database layers using AWS services.

## Architecture

The project follows a three-tier architecture:

1. **Presentation Layer:** Frontend hosted on an Amazon EC2 instance.
2. **Application Layer:** Python Flask application hosted on a private EC2 instance.
3. **Database Layer:** Amazon RDS MySQL in private subnets.

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Amazon EC2
- Application Load Balancer (ALB)
- Amazon RDS – MySQL
- NAT Gateway
- Internet Gateway
- Security Groups
- AWS IAM
- Amazon Route 53
- AWS Certificate Manager (ACM)

## Technologies Used

- Python
- Flask
- HTML
- CSS
- JavaScript
- MySQL

## Key Features

- Three-tier architecture implementation
- Public and private subnet separation
- Load balancing for frontend and backend traffic
- Private database connectivity
- Security Group-based access control
- Domain configuration and HTTPS support

## Repository Structure

```text
nexacloud-aws-three-tier-architecture/
│
├── architecture/
├── application/
├── documentation/
├── screenshots/
└── README.md
```

## Project Objective

To gain practical experience in designing, deploying, and managing a multi-tier web application using AWS cloud services.

## Author

Joel Kingsley G

**Project:** NEXACLOUD – AWS Three-Tier Architecture
