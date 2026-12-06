# Security Groups Configuration – NEXACLOUD

## 1. Overview

This document explains the Security Group configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

Amazon EC2 Security Groups act as virtual firewalls that control inbound and outbound traffic for AWS resources.

Five Security Groups are used to separate access permissions across the application layers.

## 2. Security Groups

| Security Group | Purpose |
|---|---|
| Public-ALB-SG | Controls incoming traffic to the public load balancer |
| WebServer-SG | Controls access to the web server |
| Internal-ALB-SG | Controls internal load balancer traffic |
| AppServer-SG | Controls access to the backend application server |
| DB-SG | Controls access to the MySQL database |

## 3. Public ALB Security Group

**Purpose:** Allows external users to access the public Application Load Balancer.

Expected traffic:
- HTTP – Port `80`
- HTTPS – Port `443`

The actual source CIDRs should match the configured AWS Security Group rules.

## 4. Web Server Security Group

**Purpose:** Controls network access to the public web server.

Expected traffic:
- HTTP – Port `80`
- HTTPS – Port `443`
- SSH – Port `22`, restricted to an authorized administration source.

## 5. Internal ALB Security Group

**Purpose:** Controls internal traffic to the private Application Load Balancer.

Access should be restricted to the authorized web-tier security group.

## 6. Application Server Security Group

**Purpose:** Controls access to the private backend application server.

Expected traffic:
- Flask application – Port `5000`
- SSH – Port `22`, through the configured secure administration method.

The application server should accept application traffic only from the authorized internal load balancer security group.

## 7. Database Security Group

**Purpose:** Protects the Amazon RDS MySQL database.

Expected traffic:
- MySQL – Port `3306`
- Source: AppServer-SG

The database should not accept direct MySQL connections from public internet sources.

## 8. Traffic Flow Between Security Groups

The intended communication flow is:

1. Internet users access the Public ALB.
2. The Public ALB communicates with the web tier.
3. The web tier communicates with the Internal ALB.
4. The Internal ALB forwards requests to the application tier.
5. The application server connects to RDS through port `3306`.

## 9. Security Best Practices

- Follow the principle of least privilege.
- Avoid unrestricted SSH access from `0.0.0.0/0`.
- Use Security Group references for communication between application tiers.
- Allow only the required ports.
- Avoid exposing the database directly to the internet.
- Review inbound and outbound rules regularly.

## 10. Conclusion

Separate Security Groups provide controlled communication between the public load balancer, web server, internal load balancer, application server, and database.

This helps implement network-level security for the NEXACLOUD Three-Tier AWS architecture.

**Note:** Verify the exact inbound and outbound rules in the AWS Console before treating this document as a record of the final deployed configuration.
