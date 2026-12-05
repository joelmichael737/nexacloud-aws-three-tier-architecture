# AWS Architecture Diagrams

This directory contains the architecture diagrams representing the AWS Three-Tier Web Application project deployed in the Sydney region (`ap-southeast-2`).

## 1. Three-Tier Web Application Architecture

![AWS Three-Tier Web Application Architecture](AWS_Three_Tier_Web_Application_Architecture.png)

Overall architecture showing the presentation, application, and database layers.

## 2. Isometric Architecture

![AWS Three-Tier Isometric Architecture](AWS_Three_Tier_Isometric_Architecture.png)

Isometric representation of the AWS infrastructure and communication between application tiers.

## 3. Deployment Architecture

![AWS Three-Tier Deployment Architecture](AWS_Three_Tier_Deployment_Architecture.png)

Deployment flow showing Route 53, public load balancing, web servers, internal load balancing, application servers, and RDS.

## 4. Isometric Infrastructure

![AWS Three-Tier Isometric Infrastructure](AWS_Three_Tier_Isometric_Infrastructure.png)

Visual representation of the infrastructure components across the application tiers.

## 5. VPC Subnet Architecture

![AWS VPC Subnet Architecture](AWS_VPC_Subnet_Architecture.png)

VPC network layout showing two Availability Zones, public subnets, private application subnets, and private database subnets.

## 6. Three-Tier VPC Architecture

![AWS Three-Tier VPC Architecture](AWS_Three_Tier_VPC_Architecture.png)

Detailed VPC diagram showing the Sydney region, Internet Gateway, load balancers, EC2 instances, and RDS MySQL database.

## AWS Region

Asia Pacific (Sydney) – `ap-southeast-2`

## Architecture Layers

- Presentation Layer – Web EC2
- Application Layer – Flask EC2
- Database Layer – Amazon RDS MySQL
