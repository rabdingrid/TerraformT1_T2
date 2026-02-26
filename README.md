# Final Project - Terraform AWS Infrastructure

## Overview

This project creates a highly available web infrastructure on AWS using Terraform with modular architecture. The infrastructure includes:

- **3 EC2 instances** in an Auto Scaling Group
- **Application Load Balancer (ALB)** with health checks
- **VPC** with public and private subnets across 2 availability zones
- **Security Groups** with IP-based access control
- **Apache HTTP Server** pre-installed on each instance via user data script
- **Custom website** displaying server hostname to verify load balancing

## Project Structure

```
.
├── main.tf                 # Main Terraform configuration
├── variables.tf            # Variable definitions
├── outputs.tf              # Output values
├── terraform.tfvars.example # Example variables file
├── README.md               # This file
└── modules/
    ├── network/           # Network module (VPC, subnets, ALB, security groups)
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── compute/           # Compute module (ASG, Launch Template)
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
        └── user_data.sh   # Script to install Apache and create website
```

## Prerequisites

1. AWS Account with appropriate permissions (EC2, Auto Scaling, ELB)
2. Terraform installed (>= 1.0)
3. AWS CLI configured with credentials (`aws configure`)

## Quick Start

1. **Configure AWS credentials:**
   ```bash
   aws configure
   ```

2. **Copy and edit variables:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your settings
   ```

3. **Deploy infrastructure:**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

4. **Get load balancer URL:**
   ```bash
   terraform output load_balancer_url
   ```

5. **Test the website:**
   - Open the URL in your browser
   - Refresh multiple times to see different server hostnames
   - This verifies load balancing is working

## Key Features

- **Modular Design**: Separate modules for network and compute resources
- **High Availability**: Multi-AZ deployment across 2 availability zones
- **Auto Scaling**: 3 instances managed by Auto Scaling Group
- **Load Balancing**: Application Load Balancer with health checks every 30 seconds
- **Security**: Security groups restrict access to ALB from allowed IPs only
- **Golden Image Approach**: User data script installs Apache and creates website on instance launch

## Resources Created

- **Network**: VPC, 4 Subnets (2 public, 2 private), Internet Gateway, NAT Gateway, Route Tables
- **Load Balancer**: Application Load Balancer, Target Group, Listener, Security Group
- **Compute**: Auto Scaling Group, Launch Template, 3 EC2 Instances, Security Group
- **Total**: 21 resources

## Outputs

- `load_balancer_dns`: DNS name of the load balancer
- `load_balancer_url`: Full URL to access the website
- `vpc_id`: VPC ID
- `auto_scaling_group_name`: Name of the Auto Scaling Group

## Cleanup

To destroy all resources:
```bash
terraform destroy
```

## Notes

- Update `allowed_ips` in `terraform.tfvars` to restrict ALB access to your IP address
- Resources incur AWS charges (~$1.50-2.00/day if running 24/7)
- Wait 2-3 minutes after deployment for instances to boot and become healthy
