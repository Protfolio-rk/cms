variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "The AWS region to deploy resources in."
}

variable "project_name" {
  type        = string
  description = "The name of the project."
}

# Network variables
variable "vpc_id" {
  type        = string
  description = "The ID of the VPC."
}

variable "vpc_cidr_block" {
  type        = string
  description = "The CIDR block of the VPC."
}

variable "subnet_ids" {
  type        = list(string)
  description = "The list of subnet IDs for the network."
}

variable "aws_services_gateway_sg_id" {
  type        = string
  description = "Security Group ID to get endpoint access for external services"
}

variable "api_gateway_vpclink_id" {
  type        = string
  description = "The VPC link ID for the API Gateway."
}

# Database variables
variable "database_client_sg" {
  type        = string
  description = "The security group ID for the database client."
}

variable "database_cluster_sg" {
  type        = string
  description = "The security group ID for the database cluster."
}

variable "db_master_username" {
  type        = string
  description = "The master username for the database."
}

variable "db_master_password" {
  type        = string
  sensitive   = true
  description = "The master password for the database."
}

# S3 variables

variable "bucket_name" {
  type        = string
  description = "The name of the S3 bucket."
}

# ECR
variable "cms_repository_url" {
  type        = string
  description = "The ECR URL for the CMS container."
}

# ECS/Fargate variables
variable "ecs_cluster_id" {
  type        = string
  description = "The ECS cluster ID."
}

variable "ecs_role_arn" {
  type        = string
  description = "The ECS role ARN with Task Execution permissions."
}

variable "ecs_lb_arn" {
  type        = string
  description = "ARN of load balancer"
}


# CMS Application variables
variable "payload_secret" {
  type        = string
  sensitive   = true
  description = "The secret used for payload signing."
}
