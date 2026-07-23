# 🔄 Request Flow

## 📖 Overview

This document explains how user requests travel through the AWS infrastructure of the **AWS Social Media Platform**. It describes the complete lifecycle of HTTP/HTTPS requests, from the user's browser to the backend services and back to the user.

The architecture is designed to provide **security, scalability, high availability, and fast content delivery**.

---

# 🎯 Request Flow Objectives

- Secure all incoming requests
- Distribute traffic efficiently
- Deliver static content quickly
- Process dynamic requests reliably
- Store user data securely
- Store media files in Amazon S3
- Monitor application performance

---

# 🌐 Overall Request Flow

```text
+-------------+
|    User     |
+-------------+
       │
 HTTPS Request (443)
       │
       ▼
+----------------------+
| Amazon CloudFront    |
| Content Delivery CDN |
+----------------------+
       │
       ▼
+----------------------+
| AWS WAF              |
| Web Application      |
| Firewall             |
+----------------------+
       │
       ▼
+----------------------+
| Application Load     |
| Balancer (ALB)       |
+----------------------+
       │
 ┌─────┴─────────────┐
 ▼                   ▼
+-----------+   +-----------+
| EC2 App 1 |   | EC2 App 2 |
| Apache    |   | Apache    |
| PHP       |   | PHP       |
+-----------+   +-----------+
       │
       ▼
+----------------------+
| Amazon RDS MySQL     |
+----------------------+
       │
       ▼
+----------------------+
| Amazon S3            |
| Media Storage        |
+----------------------+
       │
       ▼
+-------------+
| User        |
+-------------+
```

---

# 📥 User Access Flow

When a user visits the website, the following process occurs.

```text
User

↓

DNS Resolution

↓

CloudFront

↓

AWS WAF Inspection

↓

Application Load Balancer

↓

Healthy EC2 Instance

↓

PHP Application

↓

Response

↓

User
```

### Process

1. The user enters the website URL.
2. The browser sends an HTTPS request.
3. CloudFront receives the request.
4. AWS WAF inspects the request for malicious traffic.
5. The Application Load Balancer forwards the request to a healthy EC2 instance.
6. Apache serves the PHP application.
7. The application generates the response.
8. The response is returned to the user.

---

# 🔐 User Login Flow

```text
User

↓

Login Form

↓

CloudFront

↓

AWS WAF

↓

Application Load Balancer

↓

PHP Login Module

↓

Amazon RDS

↓

Validate Credentials

↓

Login Success / Failure

↓

User Dashboard
```

### Steps

1. User enters email and password.
2. Request reaches the PHP application.
3. PHP queries Amazon RDS.
4. Credentials are validated.
5. Session is created.
6. User is redirected to the dashboard.

---

# 📝 Create Post Flow

```text
User

↓

Write Post

↓

Submit

↓

Application

↓

Store Post

↓

Amazon RDS

↓

Success Response

↓

Feed Updated
```

### Process

- User creates a new post.
- PHP validates the input.
- Post details are saved in Amazon RDS.
- Success response is returned.
- News feed is refreshed.

---

# 🖼 Image Upload Flow

```text
User

↓

Choose Image

↓

PHP Application

↓

Validate File

↓

Amazon S3

↓

Generate Object URL

↓

Store URL in Amazon RDS

↓

Success

↓

User
```

### Process

1. User selects an image.
2. PHP validates file type and size.
3. File is uploaded to Amazon S3.
4. S3 returns the object URL.
5. URL is stored in Amazon RDS.
6. Post is displayed with the uploaded image.

### Benefits

- Unlimited storage
- High durability
- Faster image delivery
- Reduced EC2 storage usage

---

# 📰 News Feed Flow

```text
User

↓

Request Feed

↓

Application

↓

Amazon RDS

↓

Retrieve Posts

↓

Retrieve Image URLs

↓

Generate Feed

↓

User
```

### Process

- User opens the news feed.
- PHP fetches posts from Amazon RDS.
- Image URLs are retrieved.
- Images are loaded from Amazon S3.
- Complete feed is displayed.

---

# 👤 Profile Update Flow

```text
User

↓

Edit Profile

↓

Application

↓

Validate Data

↓

Amazon RDS

↓

Update Profile

↓

Success

↓

User
```

---

# 📂 Static Content Flow

```text
Browser

↓

CloudFront

↓

Cached Content?

│

├── Yes

│      ↓

│   Return Cached File

│

└── No

       ↓

Application Load Balancer

↓

EC2

↓

Return File

↓

CloudFront Cache

↓

User
```

### Cached Content

- CSS
- JavaScript
- Images
- Icons
- Static Assets

---

# ⚖ Load Balancing Flow

```text
Incoming Requests

↓

Application Load Balancer

↓

Health Check

↓

Healthy EC2 Instance

↓

Application Response
```

### Benefits

- Traffic distribution
- High availability
- Fault tolerance

---

# 📈 Auto Scaling Flow

```text
CloudWatch

↓

Monitor CPU

↓

CPU > 70%

↓

Launch New EC2 Instance

↓

Register with ALB

↓

Serve Traffic
```

Scale In

```text
CPU < 30%

↓

Terminate Instance

↓

Reduce Cost
```

---

# 🛡 Security Request Flow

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

Security Group

↓

EC2

↓

IAM Role

↓

Amazon RDS
Amazon S3
```

### Security Checks

- HTTPS encryption
- WAF filtering
- Security Group rules
- IAM authorization
- Database isolation

---

# 📊 Monitoring Flow

```text
EC2

↓

CloudWatch Agent

↓

CloudWatch

↓

Metrics

↓

Dashboard

↓

CloudWatch Alarms
```

### Metrics Monitored

- CPU Utilization
- Memory Usage
- Disk Usage
- Network Traffic
- HTTP Requests
- Error Logs

---

# 💾 Backup Flow

```text
Application Data

↓

Amazon RDS

↓

AWS Backup

↓

Recovery Point

↓

Restore (If Required)
```

---

# 🚨 Error Handling Flow

```text
User Request

↓

Application

↓

Error?

├── No
│
│   Return Response
│
└── Yes
    │
    ▼
Log Error

↓

CloudWatch Logs

↓

Administrator Review
```

---

# 📌 Complete Request Lifecycle

```text
User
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
EC2 (Apache + PHP)
 │
 ├──────────────► Amazon RDS
 │                    │
 │                    ▼
 │             User Data
 │
 └──────────────► Amazon S3
                      │
                      ▼
                 Media Files
                      │
                      ▼
Application Response
 │
 ▼
CloudFront
 │
 ▼
User
```

---

# ✅ Request Flow Summary

| Component | Responsibility |
|-----------|----------------|
| CloudFront | Delivers cached content with low latency |
| AWS WAF | Filters malicious web requests |
| Application Load Balancer | Distributes incoming traffic across healthy EC2 instances |
| Amazon EC2 | Runs the PHP web application |
| Amazon RDS | Stores user accounts, posts, and application data |
| Amazon S3 | Stores uploaded images and media files |
| IAM | Provides secure access to AWS resources |
| CloudWatch | Monitors application and infrastructure health |
| AWS Backup | Protects critical data with automated backups |

---

# 🎯 Key Benefits

- Secure HTTPS communication
- Protection against common web attacks
- High availability through load balancing
- Automatic scaling during traffic spikes
- Reliable managed database
- Durable media storage
- Fast global content delivery
- Centralized monitoring and alerting
- Automated backup and recovery

---

# 📚 Related Documentation

- [AWS Architecture](aws-architecture.md)
- [Deployment Workflow](deployment-workflow.md)
- [Security Architecture](security-architecture.md)
- [Project Roadmap](project-roadmap.md)

---