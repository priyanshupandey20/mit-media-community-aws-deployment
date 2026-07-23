# 🚀 Deployment Workflow

## 📖 Overview

This document describes the complete deployment workflow of the **AWS Social Media Platform**. The application is deployed on Amazon Web Services (AWS) using a scalable and secure architecture. The deployment includes Amazon EC2, Amazon RDS, Amazon S3, CloudFront, AWS WAF, Application Load Balancer (ALB), Auto Scaling, CloudWatch, AWS Backup, and IAM.

---

# 🎯 Deployment Objectives

- Deploy a PHP web application on AWS.
- Store application data securely in Amazon RDS.
- Store media files in Amazon S3.
- Deliver static content using Amazon CloudFront.
- Protect the application using AWS WAF.
- Distribute traffic using Application Load Balancer.
- Automatically scale infrastructure with Auto Scaling.
- Monitor resources using Amazon CloudWatch.
- Protect resources using AWS Backup.
- Secure AWS resources with IAM.

---

# 🏗 Deployment Workflow Diagram

```text
                     Developer
                         │
                         │
               Upload Source Code
                         │
                         ▼
                  GitHub Repository
                         │
                         │ Clone
                         ▼
               Amazon EC2 Instance
              (Ubuntu + Apache + PHP)
                         │
        ┌────────────────┼─────────────────┐
        │                │                 │
        ▼                ▼                 ▼
   Amazon RDS       Amazon S3        CloudWatch
   MySQL Database   Media Storage     Monitoring
        │
        ▼
 Application Load Balancer
        │
        ▼
   Amazon CloudFront
        │
        ▼
      AWS WAF
        │
        ▼
      End Users
```

---

# 📌 Deployment Steps

---

# Step 1 — Create AWS Infrastructure

Create the required AWS resources.

### Services

- Amazon EC2
- Amazon RDS
- Amazon S3
- IAM Role
- Application Load Balancer
- Auto Scaling Group
- CloudFront Distribution
- AWS WAF
- CloudWatch
- AWS Backup

---

# Step 2 — Launch EC2 Instance

Launch an Ubuntu EC2 instance.

### Configuration

| Setting | Value |
|---------|-------|
| Operating System | Ubuntu Server |
| Web Server | Apache |
| Runtime | PHP |
| Security Group | HTTP, HTTPS, SSH |
| IAM Role | S3 Access |

---

# Step 3 — Install Required Packages

Install all required software.

- Apache
- PHP
- PHP Extensions
- Composer
- Git

Example

```bash
sudo apt update
sudo apt install apache2 php php-mysql unzip git composer
```

---

# Step 4 — Deploy Application

Clone or upload the application.

```bash
git clone <repository-url>
```

or

Copy the project into

```
/var/www/html/
```

---

# Step 5 — Configure Apache

Configure Apache Virtual Host.

Enable

- Rewrite Module
- SSL
- Virtual Host

Restart Apache.

```bash
sudo systemctl restart apache2
```

---

# Step 6 — Configure Amazon RDS

Create an Amazon RDS MySQL instance.

Update the application database configuration.

```
Host

Database

Username

Password
```

Verify database connectivity.

---

# Step 7 — Configure Amazon S3

Create an S3 bucket for media uploads.

Attach an IAM Role to the EC2 instance.

Application workflow

```
User Upload

↓

PHP Application

↓

Amazon S3

↓

Store File URL in Database
```

Benefits

- Unlimited Storage
- High Durability
- Secure Storage

---

# Step 8 — Configure HTTPS

Generate an SSL certificate.

Enable HTTPS.

Redirect HTTP traffic to HTTPS.

```
HTTP

↓

HTTPS
```

Benefits

- Secure Communication
- Data Encryption

---

# Step 9 — Configure Application Load Balancer

Create an Application Load Balancer.

Register EC2 instances.

Configure

- Listener
- Target Group
- Health Check

Traffic Flow

```
Users

↓

Application Load Balancer

↓

EC2 Instance 1

EC2 Instance 2
```

Benefits

- Load Distribution
- High Availability

---

# Step 10 — Configure Auto Scaling

Create an Auto Scaling Group.

Configuration

| Setting | Value |
|---------|-------|
| Minimum Instances | 1 |
| Desired Instances | 2 |
| Maximum Instances | 4 |

Scaling Policy

```
CPU > 70%

↓

Launch New Instance
```

```
CPU < 30%

↓

Terminate Instance
```

Benefits

- Automatic Scaling
- Cost Optimization

---

# Step 11 — Configure CloudFront

Create a CloudFront Distribution.

Origin

```
Application Load Balancer
```

Purpose

- Content Caching
- Reduced Latency
- Faster Website Loading

---

# Step 12 — Configure AWS WAF

Attach WAF to CloudFront.

Protection

- SQL Injection
- Cross Site Scripting (XSS)
- Malicious Requests
- Rate Limiting

Benefits

- Improved Security
- DDoS Protection

---

# Step 13 — Configure CloudWatch

Enable monitoring.

Monitor

- CPU Utilization
- Memory Usage
- Disk Usage
- Network Traffic
- Application Logs

Benefits

- Real-time Monitoring
- Alerts
- Performance Tracking

---

# Step 14 — Configure AWS Backup

Enable automated backups.

Backup

- Amazon RDS
- EC2 Volumes

Benefits

- Disaster Recovery
- Data Protection

---

# Step 15 — Final Production Architecture

```text
                     Internet Users
                           │
                           ▼
                   Amazon CloudFront
                           │
                           ▼
                        AWS WAF
                           │
                           ▼
               Application Load Balancer
                     │             │
                     ▼             ▼
                EC2 Instance   EC2 Instance
                     │             │
                     └──────┬──────┘
                            ▼
                     Amazon RDS MySQL

              EC2
               │
        ┌──────┴────────┐
        ▼               ▼
   Amazon S3      CloudWatch
```

---

# ✅ Deployment Checklist

| Task | Status |
|------|--------|
| Launch EC2 | ✅ |
| Install Apache | ✅ |
| Install PHP | ✅ |
| Configure Database | ✅ |
| Deploy Application | ✅ |
| Configure Amazon RDS | ✅ |
| Configure Amazon S3 | ✅ |
| Configure SSL | ✅ |
| Configure ALB | ✅ |
| Configure Auto Scaling | ✅ |
| Configure CloudFront | ✅ |
| Configure AWS WAF | ✅ |
| Configure CloudWatch | ✅ |
| Configure AWS Backup | ✅ |

---

# 🎯 Deployment Outcome

The application is successfully deployed on AWS with the following capabilities:

- High Availability
- Scalability
- Secure HTTPS Communication
- Media Storage using Amazon S3
- Managed Database using Amazon RDS
- Traffic Distribution using Application Load Balancer
- Content Delivery using CloudFront
- Application Protection using AWS WAF
- Monitoring using CloudWatch
- Automated Backup using AWS Backup
- IAM-based Secure Access

---

# 📚 Related Documentation

- [AWS Architecture](aws-architecture.md)
- [Request Flow](request-flow.md)
- [Project Roadmap](project-roadmap.md)

---