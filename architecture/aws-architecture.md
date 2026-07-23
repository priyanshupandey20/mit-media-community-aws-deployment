# 🏗️ AWS Architecture Documentation

## 📖 Overview

The **AWS Social Media Platform** is a scalable, secure, and highly available cloud-based application deployed on Amazon Web Services (AWS). The architecture follows AWS best practices by separating the application, database, storage, security, monitoring, and networking layers.

The application is built using **PHP** and **MySQL** and is deployed on **Amazon EC2**. User-generated media files are stored in **Amazon S3**, while application data is stored in **Amazon RDS MySQL**. Traffic is distributed using an **Application Load Balancer (ALB)**, protected by **AWS WAF**, accelerated using **Amazon CloudFront**, and monitored through **Amazon CloudWatch**.

---

# 🎯 Architecture Goals

- High Availability
- Scalability
- Security
- Performance
- Reliability
- Cost Optimization
- Easy Maintenance

---

# 🏗️ Complete AWS Architecture Diagram

```text
                           Internet Users
                                  │
                                  │ HTTPS (443)
                                  ▼
                    +-----------------------------+
                    |       Amazon CloudFront     |
                    +-----------------------------+
                                  │
                                  ▼
                    +-----------------------------+
                    |          AWS WAF            |
                    +-----------------------------+
                                  │
                                  ▼
              +-----------------------------------------+
              |    Application Load Balancer (ALB)      |
              +-----------------------------------------+
                    │                           │
                    ▼                           ▼
         +------------------+         +------------------+
         | EC2 Instance 1   |         | EC2 Instance 2   |
         | Apache + PHP     |         | Apache + PHP     |
         +------------------+         +------------------+
                    │                           │
                    └───────────────┬───────────┘
                                    │
                                    ▼
                     +-----------------------------+
                     |      Amazon RDS MySQL       |
                     +-----------------------------+

                    EC2 Instances
                         │
        ┌────────────────┴────────────────┐
        ▼                                 ▼
+--------------------+          +--------------------+
|    Amazon S3       |          |   CloudWatch       |
| Media Storage      |          | Monitoring & Logs  |
+--------------------+          +--------------------+

                     AWS Backup protects
                     EC2 Volumes and RDS
```

---

## 🌐 Request Flow

### Step 1 – User Accesses the Website

The user opens the website in a browser.

```
User
   │
HTTPS Request
   │
CloudFront
```

CloudFront serves cached content from the nearest edge location to reduce latency.

...