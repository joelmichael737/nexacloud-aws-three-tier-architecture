
# Architecture – NEXACLOUD AWS Three-Tier Architecture

## Overview

This directory contains the architecture diagrams and infrastructure design documentation for the NEXACLOUD AWS Three-Tier Web Application.

The project uses a three-tier architecture to separate the frontend, application, and database layers.

## Architecture Components

### 1. Presentation Layer
- Amazon EC2 Web Server
- Public Application Load Balancer
- Public Subnets

### 2. Application Layer
- Amazon EC2 Application Server
- Internal Application Load Balancer
- Private Application Subnets
- Python Flask Application

### 3. Database Layer
- Amazon RDS MySQL
- Private Database Subnets
- Database Security Group

## AWS Infrastructure Components

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Application Load Balancers
- Amazon EC2
- Amazon RDS
- Security Groups
- AWS IAM
- Amazon Route 53
- AWS Certificate Manager

## Architecture Diagrams

| Diagram | Description |
|---|---|
| AWS_Three_Tier_Architecture.png | Overall three-tier architecture |
| AWS_Project_Flow.png | Application request flow |
| AWS_Network_Architecture.png | VPC and subnet architecture |

## AWS Region

Asia Pacific (Sydney) – `ap-southeast-2`

## Purpose

These diagrams provide a visual representation of the AWS infrastructure, network design, application flow, and communication between the three application tiers.
