variable "project_name" {
  type = string
}

variable "region" {
  type = string
}

# Cluster

variable "ecs_cluster_id" {
  type = string
}

variable "ecs_role_arn" {
  type = string
}

variable "alb_arn" {
  type = string
}

# Network
variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_ids" {
  type = list(string)
  description = "Should grant egress access to s3, documentdb, and cloudwatch"
}

variable "vpc_cidr_block" {
  type = list(string)
}

# Container Specs
variable "container_image_url" {
  type = string
}

# Environment Variables

variable "container_port" {
  type    = number
  default = 3000
}

variable "payload_secret" {
  type = string
}

## Database
variable "db_connection_string" {
  type = string
}

## Object Storage
variable "s3_bucket_name" {
  type = string
}

variable "s3_user_access_key" {
  type = string
}

variable "s3_user_secret_key" {
  type = string
}


# Defaults - Compute Scaling
variable "desired_count" {
  type    = number
  default = 1
}

variable "cms_cpu" {
  type    = string
  default = "512"
}

variable "cms_memory" {
  type    = string
  default = "1024"
}