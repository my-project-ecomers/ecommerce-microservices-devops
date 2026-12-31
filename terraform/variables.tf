variable "aws_region" {
  description = "AWS region where the infrastructure will be created."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
  default     = "ecommerce"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name must use lowercase letters, numbers, and hyphens only."
  }
}

variable "environment" {
  description = "Environment name used in resource names and tags."
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "EC2 instance type for the application server."
  type        = string
  default     = "m7i-flex.large"

  validation {
    condition     = contains(["t3.small", "c7i-flex.large", "m7i-flex.large"], var.instance_type)
    error_message = "Use t3.small, c7i-flex.large, or m7i-flex.large for this project."
  }
}

variable "key_name" {
  description = "Name of an existing EC2 key pair in the selected region."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Your public IP address in CIDR format, for example 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0)) && var.allowed_ssh_cidr != "0.0.0.0/0"
    error_message = "Allowed SSH CIDR must be a valid CIDR and must not be 0.0.0.0/0."
  }
}

variable "root_volume_size" {
  description = "Size of the EC2 root EBS volume in GiB."
  type        = number
  default     = 20

  validation {
    condition     = var.root_volume_size >= 8 && var.root_volume_size <= 30
    error_message = "Root volume size must be between 8 and 30 GiB."
  }
}
