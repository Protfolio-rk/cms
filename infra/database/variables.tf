variable "project_name" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "master_username" {
  type = string
}

variable "master_password" {
  type = string
}

variable "security_group_ids" {
  type = list(string)
}
