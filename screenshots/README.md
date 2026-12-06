# AWS Three-Tier Project – Screenshots

## Overview

This folder contains 40 screenshots documenting the implementation and configuration of the NEXACLOUD AWS Three-Tier Web Application project.

The screenshots are arranged in the project workflow order, starting from VPC creation and ending with the live website and SSL certificate verification.

## Screenshot Gallery

### 01. VPC and Network Configuration

1. [VPC Configuration](three-tier-vpc.png)
2. [VPC Subnets Overview](three-tier-vpc-subnets.png)
3. [Application Private Subnet – AZ1](app-private-1-subnet.png)
4. [Application Private Subnet – AZ2](app-private-2-subnet.png)
5. [Database Private Subnet – AZ1](db-private-1-subnet.png)
6. [Database Private Subnet – AZ2](db-private-2-subnet.png)
7. [Web Public Subnet – AZ1](web-public-1-subnet.png)
8. [Web Public Subnet – AZ2](web-public-2-subnet.png)

### 02. Route Tables and Gateways

9. [Route Tables Overview](three-tier-vpc-route-tables.png)
10. [Public Route Table](public-route-table.png)
11. [Private Database Route Table](private-db-route-table.png)
12. [Private Application Route Table – AZ2](private-app-route-table-az2.png)
13. [Private Application Route Table – AZ1](private-app-route-table-az1.png)
14. [Internet Gateway](three-tier-vpc-internet-gateways.png)
15. [Elastic IP Configuration](three-tier-vpc-elastic-ip.png)
16. [NAT Gateway Configuration](three-tier-vpc-nat-gateways.png)
17. [Network ACL Configuration](three-tier-vpc-network-acl.png)

### 03. Security Group Configuration

18. [Security Groups Overview](three-tier-vpc-security-groups.png)
19. [Web Server Security Group](three-tier-vpc-webserver-security-group.png)
20. [Public ALB Security Group](three-tier-vpc-public-alb-security-group.png)
21. [Internal ALB Security Group](three-tier-vpc-internal-alb-security-group.png)
22. [Application Server Security Group](three-tier-vpc-appserver-security-group.png)
23. [Database Security Group](three-tier-vpc-db-security-group.png)

### 04. Database Configuration

24. [RDS Database Subnet Group](three-tier-db-subnet-group.png)
25. [Amazon RDS MySQL Configuration](three-tier-db-mysql.png)

### 05. IAM and EC2 Configuration

26. [EC2 SSM IAM Role](three-tier-iam-ec2-ssm-role.png)
27. [Application Server EC2 Instance](three-tier-ec2-app-server-instance.png)
28. [Web Server EC2 Instance](three-tier-ec2-web-server-instance.png)

### 06. Target Group Configuration

29. [Target Groups Overview](three-tier-ec2-target-groups.png)
30. [Backend Target Group](three-tier-ec2-backend-target-group.png)
31. [Frontend Target Group](three-tier-ec2-frontend-target-group.png)

### 07. Application Load Balancer Configuration

32. [Application Load Balancers Overview](three-tier-ec2-albs.png)
33. [Internal Application Load Balancer](three-tier-ec2-backend-internal-alb.png)
34. [Internal ALB Listeners and Rules](three-tier-ec2-backend-internal-alb-listeners-&-rules.png)
35. [Public Application Load Balancer](three-tier-ec2-frontend-public-alb.png)
36. [Public ALB Listeners and Rules](three-tier-ec2-frontend-public-alb-listeners-&-rules.png)

### 08. Domain and SSL Configuration

37. [ACM SSL Certificate](three-tier-acm-certificate.png)
38. [ACM Certificate – Route 53 Attachment](three-tier-acm-to-existing-r53-attachment.png)

### 09. Live Application Verification

39. [NEXACLOUD Live Website](three-tier-aws-project-website.png)
40. [Website Certificate Verification](three-tier-aws-project-website-certificate.png)

## Project Information

- **Project:** NEXACLOUD – AWS Three-Tier Web Application
- **Cloud Provider:** Amazon Web Services
- **Region:** Asia Pacific (Sydney) – `ap-southeast-2`
- **VPC:** `Three-Tier-VPC`
- **Application URL:** https://three-tier.joelcloud.co.in

## Purpose

These screenshots provide visual evidence of the AWS infrastructure configuration, networking setup, security implementation, database deployment, load balancing, domain configuration, and final application accessibility.

---

**NEXACLOUD – AWS Three-Tier Web Application**
