# Load Balancer Configuration – NEXACLOUD

## 1. Overview

This document explains the Application Load Balancer (ALB) configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

Two Application Load Balancers are configured to manage traffic between the public-facing web tier and the private application tier.

## 2. AWS Service

**Service:** Elastic Load Balancing  
**Load Balancer Type:** Application Load Balancer (ALB)  
**AWS Region:** Asia Pacific (Sydney) – `ap-southeast-2`

## 3. Public Application Load Balancer

The Public Application Load Balancer handles incoming traffic from external users.

### Purpose

- Acts as the public entry point for the web application.
- Receives incoming application requests.
- Routes requests to the configured web tier targets.
- Supports application availability across the public network layer.

### Network Placement

The public load balancer is associated with the public subnets.

## 4. Internal Application Load Balancer

The Internal Application Load Balancer is used for communication within the application infrastructure.

### Purpose

- Provides an internal traffic entry point for the application tier.
- Keeps application-tier access separate from direct public access.
- Routes requests to its configured application targets.

### Network Placement

The internal load balancer is associated with private application subnets.

## 5. Load Balancer Components

The following components are used when configuring an Application Load Balancer:

| Component | Purpose |
|---|---|
| Listeners | Check incoming connection requests |
| Listener Rules | Define traffic forwarding conditions |
| Target Groups | Identify registered backend targets |
| Health Checks | Monitor target availability |
| Security Groups | Control allowed network traffic |

## 6. Traffic Flow

The application uses separate public and internal load balancing layers.

1. External users access the application through its public endpoint.
2. Incoming requests are handled by the Public Application Load Balancer.
3. Traffic is forwarded to the configured web-tier target.
4. Internal application requests are handled through the Internal Application Load Balancer.
5. The internal load balancer forwards traffic to its configured application-tier target.

## 7. Security Configuration

- The public load balancer accepts traffic according to its security group rules.
- The internal load balancer is designed for private network communication.
- Security Groups restrict access between the web and application tiers.
- The database is accessed by the application tier rather than directly by external users.

## 8. Health Checks

Application Load Balancer target groups support health checks to determine whether registered targets are healthy.

The configured health-check protocol, port, and path should be verified from the AWS Console.

## 9. Conclusion

The use of public and internal Application Load Balancers separates external traffic handling from internal application communication.

This configuration supports the traffic management design of the NEXACLOUD Three-Tier Web Application.

