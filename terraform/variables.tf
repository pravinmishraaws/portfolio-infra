variable "project" {
  description = "Project name, used in tags and resource names."
  type        = string
  default     = "portfolio"
}

variable "environment" {
  description = "Deployment environment. Set through envs/<env>.tfvars."
  type        = string

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be either \"dev\" or \"prod\"."
  }
}

variable "region" {
  description = "AWS region."
  type        = string
  default     = "eu-west-1"
}
