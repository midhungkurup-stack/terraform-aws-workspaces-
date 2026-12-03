variable "aws_region" {
  description = "AWS Region for deployment"
  type        = string
  default     = "ap-south-2"
}

variable "instance_type" {
  description = "EC2 instance type for the target environment"
  type        = string
}

variable "environment" {
  description = "Environment name matching the active Terraform workspace"
  type        = string
}
