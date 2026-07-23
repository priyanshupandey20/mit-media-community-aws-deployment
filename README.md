# 🚀 AWS Social Media Platform

<p align="center">
  <img src="assets/architecture-diagram.png" alt="AWS Architecture" width="900">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws">
  <img src="https://img.shields.io/badge/PHP-8.x-777BB4?logo=php">
  <img src="https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql">
  <img src="https://img.shields.io/badge/Apache-Web_Server-D22128?logo=apache">
  <img src="https://img.shields.io/badge/CloudFront-CDN-blue">
  <img src="https://img.shields.io/badge/S3-Storage-green">
  <img src="https://img.shields.io/badge/RDS-MySQL-blue">
  <img src="https://img.shields.io/badge/WAF-Security-red">
</p>

## 📖 Overview

The AWS Social Media Platform is a cloud-native web application deployed on Amazon Web Services (AWS). It demonstrates how to build and deploy a scalable, secure, and highly available PHP application using core AWS services such as Amazon EC2, Amazon RDS, Amazon S3, CloudFront, AWS WAF, Application Load Balancer, Auto Scaling, CloudWatch, and AWS Backup.

This project was created to showcase practical AWS Cloud Engineering skills, including infrastructure deployment, application hosting, storage integration, security implementation, monitoring, and backup strategies.

---

## ✨ Features

- User registration and authentication
- User profile management
- Create and manage posts
- Image uploads with Amazon S3
- MySQL database hosted on Amazon RDS
- HTTPS support
- Global content delivery with CloudFront
- Traffic distribution using Application Load Balancer
- Auto Scaling for high availability
- Web application protection using AWS WAF
- Infrastructure monitoring with CloudWatch
- Automated backups using AWS Backup

---

## 🏗️ Architecture

```text
Users
   │
HTTPS
   │
CloudFront
   │
AWS WAF
   │
Application Load Balancer
   │
┌───────────────┬───────────────┐
│               │
EC2 Instance 1  EC2 Instance 2
│               │
└───────┬───────┘
        │
   Amazon RDS
        │
   Amazon S3
```

---

## ☁️ AWS Services Used

| Service | Purpose |
|---------|---------|
| Amazon EC2 | Hosts the PHP application |
| Amazon RDS | Managed MySQL database |
| Amazon S3 | Stores uploaded media |
| CloudFront | Global CDN |
| AWS WAF | Protects against web attacks |
| Application Load Balancer | Distributes traffic |
| Auto Scaling | Handles changing traffic loads |
| IAM | Secure access management |
| CloudWatch | Monitoring and metrics |
| AWS Backup | Automated backups |

---

## 📂 Repository Structure

```text
aws-social-media-platform/
├── README.md
├── architecture/
│   ├── aws-architecture.md
│   ├── deployment-workflow.md
│   ├── security-architecture.md
│   ├── request-flow.md
│   └── project-roadmap.md
├── source-code/
├── LICENSE
└── .gitignore
```

---

## 📚 Documentation

- AWS Architecture
- Deployment Workflow
- Security Architecture
- Request Flow
- Project Roadmap

---

## 🛠️ Technology Stack

- PHP
- MySQL
- Apache HTTP Server
- HTML
- CSS
- JavaScript

### AWS

- Amazon EC2
- Amazon RDS
- Amazon S3
- CloudFront
- AWS WAF
- Application Load Balancer
- Auto Scaling
- IAM
- CloudWatch
- AWS Backup

---

## 🚀 Deployment Workflow

1. Launch Amazon EC2 instances.
2. Install Apache, PHP, and required dependencies.
3. Deploy the application source code.
4. Configure Amazon RDS for the database.
5. Store uploaded media in Amazon S3.
6. Configure HTTPS.
7. Create an Application Load Balancer.
8. Enable Auto Scaling.
9. Configure CloudFront.
10. Protect the application with AWS WAF.
11. Enable CloudWatch monitoring.
12. Configure AWS Backup.

---

## 🔒 Security Highlights

- HTTPS encryption
- AWS WAF protection
- IAM roles
- Security Groups
- Private database access
- Secure S3 integration
- Automated backups

---

## 📈 Project Highlights

- Scalable architecture
- High availability
- Secure deployment
- Managed database
- Object storage
- CDN acceleration
- Monitoring and alerts
- Backup and recovery

---

## 📄 License

This project is licensed under the MIT License.

---

## 👤 Author

**Priyanshu Pandey**

AWS Cloud Engineer | Linux | Networking | Cloud Computing