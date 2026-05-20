# High Availability Web Application on AWS



## Introduction

This project demonstrates the deployment of a highly available and scalable web application on AWS using services such as EC2, Application Load Balancer (ALB), Auto Scaling Group (ASG), and Launch Templates.

The infrastructure was deployed across multiple Availability Zones to improve fault tolerance and availability. The application was configured using automated User Data scripts on Ubuntu EC2 instances.


## Project Objective

The objective of this project was to build a highly available and load-balanced web application infrastructure on AWS.

The project focuses on:
- Multi-AZ deployment
- Load balancing
- Auto Scaling
- Infrastructure automation
- High availability architecture

The application was deployed using Ubuntu EC2 instances and automatically configured using User Data scripts.


## Architecture Overview

The architecture consists of an Application Load Balancer distributing incoming traffic across multiple EC2 instances running in different Availability Zones.

An Auto Scaling Group was used to automatically manage EC2 instances using a Launch Template configuration.

The setup ensures:
- High availability
- Traffic distribution
- Fault tolerance
- Automated deployment

```  *** Architecture Flow ***
Users
   ↓
Application Load Balancer
   ↓
Target Group
   ↓
Auto Scaling Group
   ↓
EC2 Instances (Multiple Availability Zones)
```


## AWS Services Used

| AWS Service | Purpose |
|-------------|---------|
| EC2 | Hosting Ubuntu web servers |
| Application Load Balancer | Distributing traffic |
| Auto Scaling Group | Managing EC2 scaling and availability |
| Launch Template | Reusable EC2 configuration |
| Target Group | Registering backend EC2 instances |
| Security Groups | Firewall and traffic control |
| CloudWatch | Monitoring scaling metrics |


## Initial Project Setup

The local project structure was prepared before starting AWS deployment activities.

### Screenshot 1 – Local Project Folder Structure
![Screenshot 1 - Folder Structure](../screenshots/phase-01/screenshot-01-folder-structure.png)


## Security Group Configuration

Two Security Groups were created:
1. ALB Security Group
2. EC2 Security Group

The ALB Security Group allows HTTP traffic from the internet, while the EC2 Security Group only allows traffic from the ALB Security Group.

### Screenshot 2 – Security Groups Overview
![Screenshot 2 - Security Groups Overview](../screenshots/phase-02/screenshot-02-security-groups.png)

### Screenshot 3 – EC2 Security Group Inbound Rules
![Screenshot 3 - EC2 Security Group Rules](../screenshots/phase-02/screenshot-03-ec2-sg-rules.png)


## Launch Template Configuration

A Launch Template was created to define the EC2 instance configuration used by the Auto Scaling Group.

The Launch Template included:
- Ubuntu Server AMI
- t2.micro instance type
- EC2 Security Group
- User Data script for automatic application deployment

The User Data script automatically installs Nginx and deploys a dynamic web application during EC2 instance launch.

### Screenshot 4 – Launch Template Summary

![Screenshot 4 - Launch Template Summary](../screenshots/phase-03/screenshot-04-launch-template-summary.png)

### Screenshot 5 – User Data Script

![Screenshot 5 - User Data Script](../screenshots/phase-03/screenshot-05-user-data.png)



## User Data Automation

User Data was used to automate server configuration during EC2 instance launch.

The script performs the following tasks:
- Updates Ubuntu packages
- Installs Nginx web server
- Retrieves EC2 metadata information
- Creates a dynamic HTML webpage
- Displays instance details such as:
  - Instance ID
  - Availability Zone
  - Hostname
  - Private IP Address

This automation ensures that every EC2 instance launched by the Auto Scaling Group is configured automatically without manual intervention.


## Target Group Configuration

A Target Group was created to route traffic from the Application Load Balancer to backend EC2 instances.

Health checks were configured using:
- Protocol: HTTP
- Port: 80
- Path: /

The Target Group continuously monitors EC2 instance health and only forwards traffic to healthy instances.

### Screenshot 7 – Target Group Created

![Screenshot 7 - Target Group Created](../screenshots/phase-04/screenshot-07-target-group.png)

### Screenshot 8 – Health Check Configuration

![Screenshot 8 - Health Check Configuration](../screenshots/phase-04/screenshot-08-health-check.png)

### Screenshot 9 – Empty Targets Before ASG Attachment

![Screenshot 9 - Empty Targets](../screenshots/phase-04/screenshot-09-empty-targets.png)


## Application Load Balancer Configuration

An internet-facing Application Load Balancer (ALB) was created to distribute incoming traffic across multiple EC2 instances.

The ALB was configured across multiple Availability Zones to provide high availability and fault tolerance.

The ALB listener was configured on:
- Protocol: HTTP
- Port: 80

Traffic was forwarded to the configured Target Group.

### Screenshot 10 – Application Load Balancer Created

![Screenshot 10 - Load Balancer Created](../screenshots/phase-05/screenshot-10-alb-created.png)

### Screenshot 11 – Network Mapping

![Screenshot 11 - Network Mapping](../screenshots/phase-05/screenshot-11-network-mapping.png)

### Screenshot 12 – Listener and Routing

![Screenshot 12 - Listener and Routing](../screenshots/phase-05/screenshot-12-listener-routing.png)

### Screenshot 13 – ALB DNS Name

![Screenshot 13 - ALB DNS](../screenshots/phase-05/screenshot-13-alb-dns.png)


## Auto Scaling Group Configuration

An Auto Scaling Group (ASG) was created to automatically manage EC2 instances using the Launch Template configuration.

The Auto Scaling Group was configured with:
- Minimum Capacity: 2
- Desired Capacity: 2
- Maximum Capacity: 4

The ASG distributes EC2 instances across multiple Availability Zones to improve application availability.

Health checks from both EC2 and the Application Load Balancer were enabled.

### Screenshot 14 – Auto Scaling Group

![Screenshot 14 - Auto Scaling Group](../screenshots/phase-06/screenshot-14-asg.png)

### Screenshot 15 – Running EC2 Instances

![Screenshot 15 - Running EC2 Instances](../screenshots/phase-06/screenshot-15-ec2-running.png)

### Screenshot 16 – Healthy Targets

![Screenshot 16 - Healthy Targets](../screenshots/phase-06/screenshot-16-healthy-targets.png)


## Application Verification

The application was accessed using the Application Load Balancer DNS name.

The web application successfully displayed:
- Instance ID
- Availability Zone
- Hostname
- Private IP Address

Load balancing behavior was verified by refreshing the application multiple times and observing different EC2 instance details.

### Screenshot 18 – Application Accessed via ALB

![Screenshot 18 - Application via ALB](../screenshots/phase-07/screenshot-18-app-via-alb.png)

### Screenshot 19 – Load Balancing Verification

![Screenshot 19 - Load Balancing Proof](../screenshots/phase-07/screenshot-19-load-balancing.png)



## Problems Faced and Solutions

### Problem 1 – Target Group Health Check Issues

Initially, the Target Group showed unhealthy targets because the EC2 instances required time to complete the User Data execution and Nginx installation.

#### Solution
Waited for EC2 initialization to complete and verified:
- Nginx installation
- Security Group configuration
- Health check path configuration

---

### Problem 2 – Security Group Configuration

During setup, proper communication between the ALB and EC2 instances was required.

#### Solution
Configured:
- ALB Security Group to allow HTTP traffic from the internet
- EC2 Security Group to allow HTTP traffic only from the ALB Security Group

---

### Problem 3 – Screenshot Security Concerns

Some screenshots contained public IP address information.

#### Solution
Sensitive information such as public IP addresses and account-related details were blurred before preparing documentation for public sharing.


## Security Best Practices Implemented

The following AWS security best practices were followed during the implementation:

- EC2 instances were placed behind an Application Load Balancer
- SSH access was restricted to the local public IP address
- Security Groups were configured with minimum required access
- EBS encryption was enabled for EC2 storage
- Public access was allowed only through the ALB
- User Data automation reduced manual server configuration


## Learning Outcomes

This project helped in understanding the following AWS and cloud concepts:

- High Availability architecture
- Multi-AZ deployment
- Application Load Balancer configuration
- Auto Scaling Group implementation
- Launch Template usage
- EC2 User Data automation
- Security Group configuration
- Health checks and Target Groups
- Infrastructure troubleshooting
- Cloud architecture design


## Future Improvements

The following enhancements can be implemented in future versions of this project:

- HTTPS configuration using AWS Certificate Manager (ACM)
- Custom domain using Route 53
- CloudFront integration
- CI/CD pipeline using GitHub Actions
- Infrastructure as Code using Terraform
- Docker container deployment
- ECS or Kubernetes deployment
- CloudWatch dashboards and monitoring alerts



## Conclusion

This project successfully demonstrated the deployment of a highly available and scalable web application architecture on AWS.

The implementation included:
- Multi-AZ EC2 deployment
- Application Load Balancer configuration
- Auto Scaling Group setup
- Automated provisioning using User Data
- Health monitoring using Target Groups

The project provided practical experience with AWS cloud infrastructure, networking, automation, and high availability concepts.



## Final Validation Checklist

| Task | Status |
|------|--------|
| Launch Template Created | ✅ |
| Security Groups Configured | ✅ |
| Target Group Created | ✅ |
| Application Load Balancer Created | ✅ |
| Auto Scaling Group Configured | ✅ |
| EC2 Instances Running | ✅ |
| Healthy Targets Verified | ✅ |
| Application Accessible via ALB | ✅ |
| Load Balancing Verified | ✅ |
| Documentation Completed | ✅ |
