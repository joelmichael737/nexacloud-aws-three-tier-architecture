# AWS Infrastructure Setup – NEXACLOUD

## 1. Overview

This document explains the AWS infrastructure setup for the NEXACLOUD Three-Tier Web Application project.

The infrastructure is deployed in the Asia Pacific (Sydney) region using Amazon VPC, EC2, RDS, Application Load Balancers, Internet Gateway, and NAT Gateway.

## 2. AWS Region

- Region Name: Asia Pacific (Sydney)
- Region Code: `ap-southeast-2`

## 3. VPC Configuration

| Property | Configuration |
|---|---|
| VPC Name | Three-Tier-VPC |
| IPv4 CIDR | `10.0.0.0/16` |
| Region | `ap-southeast-2` |

The VPC provides an isolated network environment for the web application infrastructure.

## 4. Subnet Configuration

Six subnets are configured across two Availability Zones.

| Subnet Name | CIDR Block | Type |
|---|---|---|
| Web-Public-1 | `10.0.1.0/24` | Public |
| Web-Public-2 | `10.0.2.0/24` | Public |
| App-Private-1 | `10.0.3.0/24` | Private |
| App-Private-2 | `10.0.4.0/24` | Private |
| DB-Private-1 | `10.0.5.0/24` | Private |
| DB-Private-2 | `10.0.6.0/24` | Private |

## 5. Internet Gateway

An Internet Gateway named `Three-Tier-IGW` is attached to the VPC.

It provides internet connectivity to resources located in the public subnets through the public route table.

## 6. NAT Gateway

A NAT Gateway named `Three-Tier-NAT` is configured in a public subnet.

It allows resources in the private application subnets to initiate outbound internet connections without directly exposing them to incoming internet traffic.

## 7. Route Table Configuration

The route tables control traffic flow between the subnets and network gateways.

- Public Route Table: Associated with public subnets and configured with a default route through the Internet Gateway.
- Private Application Route Tables: Configured to route outbound internet traffic through the NAT Gateway.
- Database Route Table: Maintains local VPC routing without a default internet route.

## 8. Application Load Balancers

Two Application Load Balancers are used:

- Public Application Load Balancer – receives incoming web application traffic.
- Internal Application Load Balancer – handles internal traffic towards the application tier.

## 9. Compute and Database Resources

- Amazon EC2 is used to host the frontend and backend application components.
- Amazon RDS for MySQL is used for database storage.
- The application server and database are placed in private subnets.

## 10. Infrastructure Security

Security Groups control inbound and outbound traffic between the different application layers.

The database accepts MySQL traffic only from the application tier's security group.

## 11. Infrastructure Summary

| Component | Configuration |
|---|---|
| VPC | Three-Tier-VPC |
| CIDR | `10.0.0.0/16` |
| Subnets | 6 |
| Availability Zones | 2 |
| Internet Gateway | Three-Tier-IGW |
| NAT Gateway | Three-Tier-NAT |
| Load Balancers | Public ALB and Internal ALB |
| Compute | Amazon EC2 |
| Database | Amazon RDS MySQL |

## 12. Conclusion

The AWS infrastructure provides a structured network environment for deploying the NEXACLOUD Three-Tier Web Application. Public and private subnet separation, routing configuration, load balancing, and security groups help organize communication between the application layers.
