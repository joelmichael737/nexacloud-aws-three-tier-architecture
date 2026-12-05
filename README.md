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
│   ├── AWS_Three_Tier_Architecture.png
│   ├── AWS_Project_Flow.png
│   └── AWS_Network_Architecture.png
│
├── application/
│   ├── frontend/
│   │   ├── index.html
│   │   ├── styles.css
│   │   └── script.js
│   │
│   └── backend/
│       ├── app.py
│       └── requirements.txt
│
├── database/
│   ├── commands.sql
│   └── database-schema.md
│
├── documentation/
│   ├── project-overview.md
│   ├── aws-infrastructure-setup.md
│   ├── vpc-and-subnet-configuration.md
│   ├── load-balancer-configuration.md
│   ├── ec2-configuration.md
│   ├── rds-database-configuration.md
│   ├── security-groups-configuration.md
│   ├── domain-and-ssl-configuration.md
│   └── deployment-guide.md
│
├── scripts/
│   ├── web-server-setup.sh
│   ├── app-server-setup.sh
│   └── database-setup.sh
│
├── screenshots/
│   ├── vpc/
│   ├── ec2/
│   ├── load-balancers/
│   ├── rds/
│   ├── security-groups/
│   ├── route53-acm/
│   └── website/
│
├── videos/
│   ├── AWS_Services_Used_For_Three_Tier_Project.mp4
│   └── NEXACLOUD_Three_Tier_Project.mp4
│
└── README.md
```

## Project Objective

To gain practical experience in designing, deploying, and managing a multi-tier web application using AWS cloud services.

## Author

Joel Kingsley G

**Project:** NEXACLOUD – AWS Three-Tier Architecture
