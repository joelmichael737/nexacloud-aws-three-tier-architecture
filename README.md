# NEXACLOUD – AWS Three-Tier Web Application

<p align="center">
  <strong>AWS Cloud Infrastructure | Three-Tier Architecture | Python Flask | MySQL</strong>
</p>

## Project Overview

NEXACLOUD is an AWS-based Three-Tier Web Application project designed to demonstrate the implementation of a scalable and secure cloud infrastructure.

The project separates the application into three independent layers: Presentation Tier, Application Tier, and Database Tier.

It uses Amazon Web Services to configure networking, compute resources, database services, load balancing, domain management, and secure application communication.

## Project Objectives

- Implement a Three-Tier Architecture using AWS.
- Configure a Virtual Private Cloud (VPC).
- Design public and private subnet architecture across two Availability Zones.
- Deploy frontend and backend applications using Amazon EC2.
- Configure Amazon RDS for MySQL.
- Implement public and internal Application Load Balancers.
- Configure Security Groups for controlled network communication.
- Configure a custom domain and HTTPS.
- Document infrastructure setup and deployment procedures.

## AWS Services Used

| AWS Service | Purpose |
|---|---|
| Amazon VPC | Isolated cloud networking |
| Amazon EC2 | Frontend and backend hosting |
| Amazon RDS | MySQL database management |
| Application Load Balancer | Application traffic distribution |
| Internet Gateway | Internet connectivity for public resources |
| NAT Gateway | Outbound internet access for private resources |
| Amazon Route 53 | DNS management |
| AWS Certificate Manager | SSL/TLS certificate management |
| AWS IAM | Identity and access management |

## Architecture Overview

The project follows a three-tier architecture.

### AWS Three-Tier Architecture Diagram

![NEXACLOUD AWS Three-Tier Architecture](architecture/AWS_Three_Tier_Architecture.png)

### 1. Presentation Tier

- Hosted on Amazon EC2.
- Uses Apache HTTP Server.
- Frontend developed using HTML, CSS, and JavaScript.
- Handles user interactions and displays the application interface.

### 2. Application Tier

- Hosted on a private Amazon EC2 instance.
- Developed using Python and Flask.
- Processes application requests.
- Communicates with the MySQL database.

### 3. Database Tier

- Uses Amazon RDS for MySQL.
- Deployed in private database subnets.
- Stores application data.
- Allows database access from the authorized application tier.

## Network Architecture

| Component | Configuration |
|---|---|
| VPC Name | Three-Tier-VPC |
| VPC CIDR | `10.0.0.0/16` |
| AWS Region | `ap-southeast-2` |
| Availability Zones | 2 |
| Public Subnets | 2 |
| Private Application Subnets | 2 |
| Private Database Subnets | 2 |
| Internet Gateway | Three-Tier-IGW |
| NAT Gateway | Three-Tier-NAT (deleted temporarily) |

### Subnet Configuration

| Subnet | CIDR Block | Type |
|---|---|---|
| Web-Public-1 | `10.0.1.0/24` | Public |
| Web-Public-2 | `10.0.2.0/24` | Public |
| App-Private-1 | `10.0.3.0/24` | Private |
| App-Private-2 | `10.0.4.0/24` | Private |
| DB-Private-1 | `10.0.5.0/24` | Private |
| DB-Private-2 | `10.0.6.0/24` | Private |

## Technology Stack

**Frontend**
- HTML5
- CSS3
- JavaScript

**Backend**
- Python 3
- Flask
- Flask-CORS
- MySQL Connector

**Database**
- Amazon RDS
- MySQL

**Web Server**
- Apache HTTP Server

**Cloud Platform**
- Amazon Web Services (AWS)

## Repository Structure

```text
nexacloud-aws-three-tier-architecture/
│
├── application/
│   ├── backend/
│   │   ├── app.py
│   │   ├── requirements.txt
│   │   └── README.md
│   │
│   ├── frontend/
│   │   ├── assets/
│   │   ├── diagrams/
│   │   ├── index.html
│   │   ├── styles.css
│   │   ├── script.js
│   │   └── README.md
│   │
│   └── README.md
│
├── architecture/
│   ├── AWS_Three_Tier_Architecture.png
│   ├── AWS_Three_Tier_Web_Application_Architecture.png
│   ├── AWS_Three_Tier_Isometric_Architecture.png
│   ├── AWS_Three_Tier_Deployment_Architecture.png
│   ├── AWS_Three_Tier_Isometric_Infrastructure.png
│   ├── AWS_VPC_Subnet_Architecture.png
│   ├── AWS_Three_Tier_VPC_Architecture.png
│   └── README.md
│
├── database/
│   ├── commands.sql
│   ├── database-schema.md
│   └── README.md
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
│   ├── deployment-guide.md
│   └── README.md
│
├── screenshots/
│   └── AWS configuration and deployment screenshots
│
├── scripts/
│   ├── web-server-setup.sh
│   ├── app-server-setup.sh
│   ├── database-setup.sh
│   └── README.md
│
├── videos/
│   ├── AWS_Three_Tier_Project_Domain.mp4
│   ├── AWS_Services_Used_For_Three_Tier_Project.mp4
│   └── README.md
│
└── README.md
```

## Application Access

**Project Domain:** https://three-tier.joelcloud.co.in

The custom domain was configured using GoDaddy, Amazon Route 53, and AWS Certificate Manager.

*Note: The application endpoint may be unavailable while the load balancers are deleted for cost optimization.*

## Security Implementation

- Separate Security Groups for each application layer.
- Private subnet deployment for application and database resources.
- Restricted database access through Security Groups.
- HTTPS configuration using AWS Certificate Manager.
- Secure handling of database credentials.
- IAM-based access management.

## Documentation and Resources

Explore the project resources:

| Folder | Description |
|---|---|
| [Application](application/) | Frontend and backend source code |
| [Architecture](architecture/) | AWS architecture diagrams |
| [Database](database/) | SQL scripts and database schema |
| [Documentation](documentation/) | Infrastructure and deployment guides |
| [Screenshots](screenshots/) | AWS console configuration screenshots |
| [Scripts](scripts/) | Server and database setup scripts |
| [Videos](videos/) | Project-related video demonstrations |

## Deployment and Automation

The `scripts/` folder contains shell scripts for:

- Web server setup using Apache.
- Python Flask application environment setup.
- MySQL client installation and RDS connectivity testing.

Refer to the [Deployment Guide](documentation/deployment-guide.md) for the project deployment workflow.

## Project Learning Outcomes

Through this project, I gained practical experience in:

- AWS VPC and subnet configuration.
- Public and private network architecture.
- EC2 instance deployment and administration.
- Amazon RDS database integration.
- Application Load Balancer configuration.
- Security Group management.
- DNS and HTTPS configuration.
- Python Flask application deployment.
- Cloud infrastructure troubleshooting.

## Current Infrastructure Status

The NAT Gateway and both Application Load Balancers were temporarily deleted to reduce AWS costs.

The configuration screenshots and project documentation are retained to support future infrastructure recreation.

The EC2 instances, RDS database, VPC, subnets, and other retained resources are managed separately.

## Author

**Project:** NEXACLOUD – AWS Three-Tier Web Application

**Cloud Platform:** Amazon Web Services

**Region:** Asia Pacific (Sydney) – `ap-southeast-2`

**GitHub Repository:** https://github.com/joelmichael737/nexacloud-aws-three-tier-architecture

---

<p align="center">
  <strong>NEXACLOUD</strong><br/>
  AWS Three-Tier Web Application Project
</p>
