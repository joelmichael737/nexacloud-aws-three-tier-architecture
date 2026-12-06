# Deployment Guide – NEXACLOUD AWS Three-Tier Architecture

## 1. Overview

This document explains the deployment workflow followed for the NEXACLOUD AWS Three-Tier Web Application project.

The application uses Amazon EC2 for hosting the frontend and backend, Amazon RDS for MySQL database services, and Application Load Balancers for traffic management.

## 2. Prerequisites

Before deployment, the following resources and configurations are required:

- AWS account
- AWS Region: `ap-southeast-2` (Sydney)
- Configured VPC and subnets
- Internet Gateway and NAT Gateway
- Required route tables
- Security Groups
- Amazon EC2 instances
- Amazon RDS for MySQL
- Application Load Balancers
- Domain and SSL/TLS certificate configuration

## 3. Infrastructure Deployment

### Step 1: Create VPC

- Create the VPC named `Three-Tier-VPC`.
- Configure CIDR block `10.0.0.0/16`.
- Create six subnets across two Availability Zones.

### Step 2: Configure Networking

- Attach the Internet Gateway.
- Create the NAT Gateway in a public subnet.
- Configure public and private route tables.
- Associate route tables with their respective subnets.

### Step 3: Configure Security Groups

Create separate Security Groups for:

- Public Application Load Balancer
- Web Server
- Internal Application Load Balancer
- Application Server
- Database

Allow only the required communication between application layers.

## 4. Database Deployment

### Step 4: Configure Amazon RDS

- Create a DB Subnet Group using the private database subnets.
- Configure an Amazon RDS MySQL instance.
- Set the database name to `appdb`.
- Configure the database Security Group.
- Keep public accessibility disabled.

### Step 5: Configure Database

Connect to the database from the authorized application server.

Use the SQL scripts available in the `database/` folder to create the required database structure and demo records.

## 5. Backend Deployment

### Step 6: Configure Application Server

- Deploy the backend application on the private EC2 instance.
- Install Python 3 and required Python packages.
- Configure the Flask application.
- Set database connection details using environment variables.
- Configure the application to listen on port `5000`.

### Step 7: Test Backend Connectivity

- Verify that the Flask application is running.
- Test the backend endpoint.
- Verify connectivity between the application server and Amazon RDS.

## 6. Frontend Deployment

### Step 8: Configure Web Server

- Deploy the frontend files on the public EC2 instance.
- Install and configure Apache HTTP Server.
- Place the HTML, CSS, and JavaScript files in the appropriate web directory.
- Start the Apache service.
- Verify that the frontend page loads correctly.

## 7. Load Balancer Configuration

### Step 9: Configure Application Load Balancers

- Configure the Public Application Load Balancer.
- Configure the Internal Application Load Balancer.
- Create and configure the required target groups.
- Configure listeners and forwarding rules.
- Verify target health from the AWS Console.

## 8. Domain and HTTPS Configuration

### Step 10: Configure Custom Domain

- Configure the required DNS records using Amazon Route 53.
- Connect the application subdomain to the AWS application endpoint.
- Configure the SSL/TLS certificate using AWS Certificate Manager.
- Verify HTTPS access through the custom domain.

**Application URL:** https://three-tier.joelcloud.co.in

## 9. Application Testing

After deployment, perform the following checks:

- Verify frontend accessibility.
- Verify backend API connectivity.
- Verify application-to-database connectivity.
- Check Application Load Balancer target health.
- Verify domain resolution.
- Confirm HTTPS access.
- Review application logs if any errors occur.

## 10. Security Checklist

- Keep application and database resources in private subnets where required.
- Restrict Security Group inbound rules.
- Avoid unrestricted SSH access.
- Disable public accessibility for the database.
- Store database credentials securely.
- Never commit passwords or private keys to GitHub.

## 11. Conclusion

The deployment process demonstrates how to build and deploy a Three-Tier Web Application using AWS services.

The project separates frontend, backend, and database components while using VPC networking, Security Groups, load balancing, and HTTPS configuration to support a structured cloud deployment.

**Note:** Verify the final configuration and deployment status of each AWS resource in the AWS Console. This guide describes the project workflow and should not be treated as proof that every resource is currently running.
