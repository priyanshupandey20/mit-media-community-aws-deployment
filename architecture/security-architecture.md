# 🔐 Security Architecture

## 📖 Overview

Security is one of the most important aspects of any cloud application. This project follows AWS security best practices to protect the application, infrastructure, user data, and media files.

The application is secured using multiple AWS services including **AWS WAF**, **IAM**, **Security Groups**, **HTTPS (SSL/TLS)**, **Amazon RDS**, **Amazon S3**, and **CloudFront**.

---

# 🎯 Security Objectives

- Protect user data
- Encrypt communication
- Prevent unauthorized access
- Secure AWS resources
- Protect against web attacks
- Enable secure file storage
- Monitor security events

---

# 🏗 Security Architecture

```text
                        Internet Users
                               │
                         HTTPS (443)
                               │
                               ▼
                     +--------------------+
                     |   CloudFront CDN   |
                     +--------------------+
                               │
                               ▼
                     +--------------------+
                     |      AWS WAF       |
                     +--------------------+
                               │
                               ▼
                  +---------------------------+
                  | Application Load Balancer |
                  +---------------------------+
                               │
                               ▼
                     +--------------------+
                     |    EC2 Instance    |
                     | Apache + PHP App   |
                     +--------------------+
                               │
          ┌────────────────────┴────────────────────┐
          ▼                                         ▼
 +----------------------+                 +----------------------+
 | Amazon RDS MySQL     |                 | Amazon S3 Bucket     |
 | Private Database     |                 | Media Storage        |
 +----------------------+                 +----------------------+

            IAM Roles control secure AWS resource access.
```

---

# 🔒 Security Layers

The application follows a **Defense in Depth** security model.

```
User
│
▼
HTTPS Encryption
│
▼
CloudFront
│
▼
AWS WAF
│
▼
Application Load Balancer
│
▼
Security Groups
│
▼
EC2
│
▼
IAM
│
▼
Amazon RDS
Amazon S3
```

---

# 🔐 HTTPS Security

All communication between users and the application is encrypted using SSL/TLS.

### Benefits

- Encrypts user credentials
- Protects sensitive information
- Prevents Man-in-the-Middle attacks
- Improves user trust

---

# 🛡 AWS WAF

AWS WAF protects the application from common web attacks.

## Protection Against

- SQL Injection (SQLi)
- Cross Site Scripting (XSS)
- Malicious Bots
- HTTP Flood Attacks
- Rate Limiting
- IP Filtering

### Request Flow

```
Internet

↓

CloudFront

↓

AWS WAF

↓

Allowed Request

↓

Application
```

Blocked requests never reach the application server.

---

# 👤 IAM Security

AWS Identity and Access Management (IAM) is used to provide secure access to AWS resources.

## IAM Responsibilities

- Access Management
- Role-Based Permissions
- Least Privilege Principle
- Temporary Credentials

### Example

```
EC2

↓

IAM Role

↓

Amazon S3
```

No AWS Access Keys are stored inside the application.

---

# 🌐 Security Groups

Security Groups act as virtual firewalls.

## EC2 Security Group

| Port | Protocol | Purpose |
|------|----------|----------|
| 22 | SSH | Server Administration |
| 80 | HTTP | Website Access |
| 443 | HTTPS | Secure Website |

---

## RDS Security Group

Only EC2 instances are allowed to access the database.

```
Internet

❌

EC2

✅

↓

Amazon RDS
```

The database cannot be accessed directly from the Internet.

---

# 🗄 Amazon RDS Security

Sensitive user data is stored inside Amazon RDS.

Security Features

- Private Database
- Security Groups
- Authentication
- Automatic Backups
- Encryption Support
- Multi-AZ Support (Optional)

---

# 📦 Amazon S3 Security

Media files are stored securely in Amazon S3.

Security Features

- IAM Role Access
- Bucket Policies
- Private Objects
- Encryption Support
- Versioning Support

Application Flow

```
User Upload

↓

PHP Application

↓

Amazon S3

↓

Store URL in Database
```

---

# 🌍 CloudFront Security

CloudFront improves both performance and security.

Benefits

- HTTPS Support
- Edge Security
- DDoS Mitigation
- Integration with AWS WAF

---

# 🔐 Application Security

The PHP application implements several security practices.

## Authentication

- Secure Login
- Password Authentication
- Session Management

---

## Session Security

- Session Validation
- Automatic Session Expiration
- Secure Cookies

---

## Input Validation

All user inputs are validated before processing.

Examples

- Form Validation
- File Validation
- Data Sanitization

---

# 📂 File Upload Security

Only valid media files are accepted.

Checks include

- File Type Validation
- File Size Validation
- Unique File Names

Files are stored in Amazon S3 instead of the EC2 server.

---

# 🔍 Monitoring and Logging

CloudWatch continuously monitors the application.

Metrics

- CPU Utilization
- Memory Usage
- Network Traffic
- Error Logs
- HTTP Requests

Benefits

- Real-Time Monitoring
- Alerting
- Troubleshooting

---

# 💾 Backup Strategy

AWS Backup protects critical resources.

Resources

- Amazon RDS
- EC2 Volumes

Benefits

- Disaster Recovery
- Data Protection
- Recovery Point Management

---

# 🚨 Threat Protection

| Threat | Protection |
|---------|------------|
| SQL Injection | AWS WAF |
| Cross Site Scripting | AWS WAF |
| DDoS Attack | CloudFront + AWS Shield |
| Unauthorized Access | IAM |
| Data Loss | AWS Backup |
| Database Exposure | Security Groups |
| Data Interception | HTTPS |

---

# 📊 Security Workflow

```text
User

↓

HTTPS

↓

CloudFront

↓

AWS WAF

↓

Application Load Balancer

↓

EC2 Application

↓

IAM Authorization

↓

Amazon RDS
Amazon S3
```

---

# ✅ Security Best Practices

- Enable HTTPS
- Follow Least Privilege Principle
- Use IAM Roles instead of Access Keys
- Restrict Database Access
- Protect Application using AWS WAF
- Monitor Infrastructure using CloudWatch
- Enable Automatic Backups
- Store Media Files in Amazon S3
- Use CloudFront for Secure Content Delivery
- Regularly Review Security Configurations

---

# 📈 Security Benefits

- Secure Communication
- High Availability
- Data Protection
- Controlled Resource Access
- Web Application Firewall
- Secure Cloud Storage
- Centralized Monitoring
- Automated Backup
- Scalable Security Architecture

---

# 📚 Related Documentation

- [AWS Architecture](aws-architecture.md)
- [Deployment Workflow](deployment-workflow.md)
- [Request Flow](request-flow.md)
- [Project Roadmap](project-roadmap.md)

---