# AWS Auto Scaling + ALB Infrastructure using Terraform

## Overview

This project provisions a highly available web infrastructure on AWS using Terraform.
It deploys an Application Load Balancer (ALB) in front of an Auto Scaling Group (ASG) across multiple Availability Zones.

## Architecture

Internet → ALB → Target Group → EC2 (Auto Scaling Group)

* **VPC** with 2 public subnets (multi-AZ)
* **Internet Gateway** for public access
* **Application Load Balancer (ALB)** as entry point
* **Target Group** for routing traffic
* **Auto Scaling Group (ASG)** to manage EC2 instances
* **Launch Template** for instance configuration
* **CloudWatch Alarms** for dynamic scaling

## Features

* High availability across multiple AZs
* Load balancing using ALB
* Auto scaling based on CPU utilization
* Health checks and automatic instance replacement
* Infrastructure as Code using Terraform

## File Structure

* `vpc.tf` – VPC, subnets, IGW, routing
* `security_groups.tf` – ALB & EC2 security groups
* `alb.tf` – Load balancer, target group, listener
* `asg.tf` – Launch template & Auto Scaling Group
* `scaling.tf` – Scaling policies & CloudWatch alarms
* `outputs.tf` – Useful outputs (ALB DNS, etc.)

## How to Run

```bash
terraform init
terraform plan
terraform apply
```

## Access

After deployment, access the application using:

```
http://<alb_dns_name>
```

## Notes

* Instances are automatically created and distributed across AZs
* Traffic is routed only through the ALB
* Scaling is triggered based on CPU thresholds
* Minimum 2 instances are always maintained

## Cleanup

```bash
terraform destroy
```
