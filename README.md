# High Availability Web Application on AWS

## Project Overview

This project demonstrates the deployment of a highly available and scalable web application architecture on AWS using EC2, Application Load Balancer (ALB), Auto Scaling Group (ASG), and Launch Templates.

The infrastructure was deployed across multiple Availability Zones to provide fault tolerance and high availability.

---

## Architecture

```text
Users
   ↓
Application Load Balancer
   ↓
Target Group
   ↓
Auto Scaling Group
   ↓
EC2 Instances (Multi-AZ)
```

---

## AWS Services Used

- EC2
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- Launch Template
- Target Group
- Security Groups
- CloudWatch

---

## Features

- Multi-AZ deployment
- High Availability architecture
- Load balancing
- Auto Scaling configuration
- User Data automation
- Health checks
- Dynamic application output

---

## Web Application Details

The application dynamically displays:
- EC2 Instance ID
- Availability Zone
- Hostname
- Private IP Address

This helps demonstrate load balancing behavior across multiple EC2 instances.

---

## Project Documentation

Detailed project documentation is available here:

[Project Documentation](documentation/project-documentation.md)

---

## Screenshots

Project screenshots are available inside the `screenshots` directory.

---

## Security Notes

Sensitive information such as public IP addresses and account-related details were removed or blurred before publishing screenshots publicly.

---

## Learning Outcomes

This project provided hands-on experience with:
- High Availability architecture
- AWS networking
- Load balancing
- Infrastructure automation
- Auto Scaling
- Cloud troubleshooting

---

## Future Improvements

- HTTPS using ACM
- Route 53 custom domain
- Terraform automation
- CI/CD pipeline
- Docker containerization
- ECS deployment

---
