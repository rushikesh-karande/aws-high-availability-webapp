# Architecture Description

## Overview

This project implements a highly available and scalable web application architecture on AWS using multiple AWS services.

The architecture was designed to ensure:
- High Availability
- Load Balancing
- Fault Tolerance
- Automated Deployment

---

## Architecture Components

### 1. Application Load Balancer (ALB)

The Application Load Balancer acts as the public entry point for the application.

Responsibilities:
- Receives incoming HTTP traffic
- Distributes traffic across EC2 instances
- Routes requests only to healthy targets

The ALB was configured across multiple Availability Zones for high availability.

---

### 2. Target Group

The Target Group manages backend EC2 instances registered behind the ALB.

Responsibilities:
- Health monitoring
- Backend target registration
- Traffic forwarding

Health checks were configured using:
- Protocol: HTTP
- Port: 80
- Path: /

---

### 3. Auto Scaling Group (ASG)

The Auto Scaling Group automatically manages EC2 instances using the Launch Template.

Responsibilities:
- Launching EC2 instances
- Replacing unhealthy instances
- Maintaining desired capacity
- Scaling infrastructure when required

The ASG was configured with:
- Minimum Capacity: 2
- Desired Capacity: 2
- Maximum Capacity: 4

---

### 4. Launch Template

The Launch Template defines reusable EC2 instance configuration.

Configured parameters:
- Ubuntu Server AMI
- t2.micro instance type
- Security Group
- User Data script

---

### 5. EC2 Instances

Ubuntu EC2 instances host the Nginx-based web application.

The application dynamically displays:
- Instance ID
- Availability Zone
- Hostname
- Private IP Address

This helps demonstrate load balancing functionality.

---

### 6. Security Groups

Two Security Groups were configured:

#### ALB Security Group
- Allows HTTP traffic from the internet

#### EC2 Security Group
- Allows HTTP traffic only from the ALB Security Group
- Allows SSH access only from the local public IP

---

## Architecture Flow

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

## High Availability Design

The architecture uses multiple Availability Zones in the us-east-1 region to improve fault tolerance and application availability.

If one Availability Zone becomes unavailable, traffic can still be served from EC2 instances running in another Availability Zone.

---

## Automation

User Data scripts were used to automate:
- Nginx installation
- Web application deployment
- Dynamic webpage generation

This ensures all EC2 instances launched by the Auto Scaling Group are configured automatically.
