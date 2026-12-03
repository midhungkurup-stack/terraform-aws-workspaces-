# Multi-Environment AWS Infrastructure with Terraform Workspaces & .tfvars

This repository demonstrates managing isolated **Dev**, **Staging**, and **Production** AWS environments from a single reusable Terraform codebase by combining **Terraform Workspaces** for state isolation with environment-specific **`.tfvars`** configuration files.

## Repository Structure
- `backend.tf`: Remote state configuration using Amazon S3 (`env:/` workspace prefixing) and DynamoDB state locking.
- `variables.tf`: Input variable declarations for AWS region, EC2 instance sizing, and environment tagging.
- `dev.tfvars` / `staging.tfvars` / `prod.tfvars`: Environment-specific configuration parameter files (`t3.micro`, `t3.small`, `t3.medium`).
- `main.tf`: Dynamic Amazon Linux 2023 AMI lookup, EC2 provisioning, and workspace-aware resource tagging.

## Usage Workflow

### 1. Initialize Remote S3 Backend
```bash
terraform init
```

### 2. Create Isolated Workspaces
```bash
terraform workspace new dev
terraform workspace new staging
terraform workspace new prod
```

### 3. Deploy to Each Environment Using Its Matching `.tfvars` File

**Development (`t3.micro`):**
```bash
terraform workspace select dev
terraform plan -var-file="dev.tfvars"
terraform apply -var-file="dev.tfvars"
```

**Staging (`t3.small`):**
```bash
terraform workspace select staging
terraform plan -var-file="staging.tfvars"
terraform apply -var-file="staging.tfvars"
```

**Production (`t3.medium`):**
```bash
terraform workspace select prod
terraform plan -var-file="prod.tfvars"
terraform apply -var-file="prod.tfvars"
```

### 4. Clean Up Resources
```bash
terraform destroy -var-file="staging.tfvars"
```
