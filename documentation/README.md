# NEXACLOUD – Project Documentation

## Overview

This folder contains the technical documentation for the NEXACLOUD AWS Three-Tier Web Application project.

It provides detailed information about the project architecture, AWS infrastructure, VPC networking, load balancers, EC2 instances, RDS database, security groups, domain configuration, and application deployment.

## Documentation Index

The following documents explain the different components and implementation steps of the project.

| No. | Documentation | Description |
|---|---|---|
| 01 | [Project Overview](project-overview.md) | Introduction, objectives, AWS services, and project architecture |
| 02 | [AWS Infrastructure Setup](aws-infrastructure-setup.md) | Overall AWS infrastructure and resource configuration |
| 03 | [VPC and Subnet Configuration](vpc-and-subnet-configuration.md) | VPC, CIDR blocks, subnets, gateways, and route tables |
| 04 | [Load Balancer Configuration](load-balancer-configuration.md) | Public and internal Application Load Balancer configuration |
| 05 | [EC2 Configuration](ec2-configuration.md) | Web server and application server deployment |
| 06 | [RDS Database Configuration](rds-database-configuration.md) | Amazon RDS MySQL setup and database connectivity |
| 07 | [Security Groups Configuration](security-groups-configuration.md) | Network access rules and security configuration |
| 08 | [Domain and SSL Configuration](domain-and-ssl-configuration.md) | GoDaddy, Route 53, ACM, and HTTPS configuration |
| 09 | [Deployment Guide](deployment-guide.md) | Step-by-step application deployment workflow |

## AWS Environment

| Property | Details |
|---|---|
| Cloud Provider | Amazon Web Services (AWS) |
| AWS Region | Asia Pacific (Sydney) |
| Region Code | `ap-southeast-2` |
| VPC Name | `Three-Tier-VPC` |
| VPC CIDR | `10.0.0.0/16` |
| Database | Amazon RDS for MySQL |
| Application Domain | `https://three-tier.joelcloud.co.in` |

## Architecture Components

The project follows a Three-Tier Architecture:

1. **Presentation Tier:** Frontend application hosted using Apache HTTP Server on Amazon EC2.
2. **Application Tier:** Python Flask backend hosted on a private Amazon EC2 instance.
3. **Database Tier:** MySQL database hosted using Amazon RDS in private database subnets.

## Project Documentation Purpose

These documents serve as a technical reference for:

- Understanding the overall project architecture.
- Learning AWS infrastructure configuration.
- Understanding public and private network design.
- Reviewing application and database deployment.
- Understanding traffic flow and security configuration.
- Preparing for technical interviews and project demonstrations.

## Related Repository Folders

- `application/` – Frontend and backend source code.
- `architecture/` – AWS architecture diagrams.
- `database/` – SQL scripts and database schema.
- `screenshots/` – AWS configuration and deployment screenshots.
- `scripts/` – Project-related scripts.
- `videos/` – Project demonstration videos.

## Project Links

**Live Application:** https://three-tier.joelcloud.co.in

**GitHub Repository:** https://github.com/joelmichael737/nexacloud-aws-three-tier-architecture

---

**NEXACLOUD – AWS Three-Tier Web Application**

*Designed and deployed as a practical AWS cloud infrastructure project.*
