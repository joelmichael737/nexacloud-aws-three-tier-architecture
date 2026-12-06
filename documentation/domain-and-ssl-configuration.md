# Domain and SSL Configuration – NEXACLOUD

## 1. Overview

This document explains the domain and HTTPS configuration used in the NEXACLOUD AWS Three-Tier Web Application project.

A custom domain is configured to provide users with a professional and secure way to access the web application.

## 2. Domain Details

| Property | Configuration |
|---|---|
| Domain Provider | GoDaddy |
| Domain | `joelcloud.co.in` |
| Application Subdomain | `three-tier.joelcloud.co.in` |
| DNS Service | Amazon Route 53 |
| AWS Region | `ap-southeast-2` |

## 3. DNS Configuration

Amazon Route 53 is used to manage DNS records for the application domain.

The application subdomain is configured to route user requests to the AWS-hosted web application.

The domain's DNS configuration connects the registered domain with the AWS infrastructure.

## 4. SSL/TLS Certificate Configuration

AWS Certificate Manager (ACM) is used to request and manage the SSL/TLS certificate.

### Purpose

- Enable secure HTTPS communication.
- Protect data exchanged between users and the web application.
- Establish an encrypted connection using SSL/TLS.

## 5. HTTPS Configuration

The application is accessed using HTTPS:

**Application URL:** https://three-tier.joelcloud.co.in

HTTPS provides encrypted communication between the user's browser and the application endpoint.

## 6. Request Flow

1. The user opens `https://three-tier.joelcloud.co.in`.
2. DNS resolution directs the request to the configured AWS application endpoint.
3. The public Application Load Balancer receives the HTTPS request.
4. The SSL/TLS certificate enables secure communication at the configured endpoint.
5. The request is forwarded according to the load balancer's listener and target group configuration.

## 7. Security Considerations

- Use HTTPS instead of unencrypted HTTP for application access.
- Keep the SSL/TLS certificate valid.
- Verify domain ownership during certificate validation.
- Configure DNS records correctly.
- Avoid exposing sensitive information through application URLs or source code.

## 8. Conclusion

GoDaddy domain registration, Amazon Route 53 DNS management, and AWS Certificate Manager provide the domain and HTTPS components of the NEXACLOUD Three-Tier Web Application.

These configurations allow users to access the application through a custom domain with encrypted communication.

**Note:** Verify the exact Route 53 records, ACM certificate region and status, and ALB listener configuration in the AWS Console before documenting them as final deployed settings.
