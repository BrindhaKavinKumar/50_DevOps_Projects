# Secure VPC Architecture with Bastion Host (Terraform)

## Overview

This project provisions a secure AWS network architecture using Terraform.
It separates public and private resources and enables controlled access to private EC2 instances via a Bastion Host.

## Architecture

Internet → IGW → Public Subnet → Bastion Host
Private Subnet → EC2 → NAT Gateway → Internet

## Components

* **VPC** – Isolated network
* **Public Subnet** – Hosts Bastion and NAT Gateway
* **Private Subnet** – Hosts private EC2 instance
* **Internet Gateway (IGW)** – Public internet access
* **NAT Gateway (with EIP)** – Outbound internet for private EC2
* **Bastion Host** – SSH jump server
* **Security Groups** – Restrict access between components

## Traffic Flow

* SSH Access:
  Laptop → Bastion → Private EC2

* Outbound Internet:
  Private EC2 → NAT Gateway → Internet

## Features

* Private EC2 has no public IP
* SSH access only through Bastion Host
* Controlled inbound/outbound traffic via Security Groups
* Internet access for private EC2 via NAT Gateway

## File Structure

* `vpc.tf` – VPC, subnets, IGW, NAT, routing
* `sg.tf` – Security groups
* `ec2.tf` – Bastion and private EC2 instances
* `variables.tf` – Input variables
* `outputs.tf` – Output values

## How to Run

```bash
terraform init
terraform plan
terraform apply
```

## Access

```bash
ssh -A -i <key.pem> ubuntu@<bastion_public_ip>
ssh ubuntu@<private_ec2_private_ip>
```

## Cleanup

```bash
terraform destroy
```

## Key Concept

Bastion Host acts as a secure entry point, ensuring private EC2 instances are not exposed to the internet.
