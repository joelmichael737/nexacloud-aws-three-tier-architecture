# VPC and Subnet Configuration – NEXACLOUD

## 1. Overview

This document explains the Virtual Private Cloud (VPC) and subnet configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

Amazon VPC provides an isolated network environment to deploy and manage AWS resources securely.

## 2. VPC Details

| Property | Configuration |
|---|---|
| VPC Name | Three-Tier-VPC |
| IPv4 CIDR | `10.0.0.0/16` |
| AWS Region | `ap-southeast-2` |
| Availability Zones | `ap-southeast-2a`, `ap-southeast-2b` |

## 3. Subnet Architecture

Six subnets are created across two Availability Zones.

### Public Subnets

Public subnets are used for internet-facing resources such as the web tier and public load balancer.

| Subnet Name | CIDR Block | Availability Zone |
|---|---|---|
| Web-Public-1 | `10.0.1.0/24` | `ap-southeast-2a` |
| Web-Public-2 | `10.0.2.0/24` | `ap-southeast-2b` |

### Private Application Subnets

Private application subnets are used to host backend application resources.

| Subnet Name | CIDR Block | Availability Zone |
|---|---|---|
| App-Private-1 | `10.0.3.0/24` | `ap-southeast-2a` |
| App-Private-2 | `10.0.4.0/24` | `ap-southeast-2b` |

### Private Database Subnets

Private database subnets are reserved for database resources.

| Subnet Name | CIDR Block | Availability Zone |
|---|---|---|
| DB-Private-1 | `10.0.5.0/24` | `ap-southeast-2a` |
| DB-Private-2 | `10.0.6.0/24` | `ap-southeast-2b` |

## 4. Internet Gateway Configuration

An Internet Gateway named `Three-Tier-IGW` is attached to the VPC.

The public route table uses the Internet Gateway as its default route to provide internet connectivity to resources in the public subnets.

## 5. NAT Gateway Configuration

A NAT Gateway named `Three-Tier-NAT` is deployed in a public subnet.

The private application route tables use the NAT Gateway for outbound internet connectivity.

This allows private application resources to access external services without being directly accessible from the internet.

## 6. Route Table Configuration

### Public Route Table

- Associated with the two public subnets.
- Local VPC traffic is routed internally.
- Default route (`0.0.0.0/0`) points to the Internet Gateway.

### Private Application Route Tables

- Associated with the private application subnets.
- Local VPC traffic remains within the VPC.
- Default route (`0.0.0.0/0`) points to the NAT Gateway.

### Database Route Table

- Associated with the private database subnets.
- Maintains local VPC communication.
- No default internet route is configured.

## 7. Network Traffic Flow

1. Internet users access the application through the public endpoint.
2. Incoming traffic reaches the public Application Load Balancer.
3. The web tier communicates with the internal application tier.
4. The application tier communicates with Amazon RDS over the private network.
5. Private application resources use the NAT Gateway for required outbound internet access.

## 8. Security Considerations

- Public-facing resources are placed in public subnets.
- Application and database resources are placed in private subnets.
- Security Groups restrict communication between application layers.
- The database does not have direct public internet access.
- Route tables control network traffic between subnets and gateways.

## 9. Conclusion

The VPC and subnet configuration separates the web, application, and database layers into different network segments.

This network design provides controlled connectivity and forms the foundation of the NEXACLOUD Three-Tier AWS architecture.
