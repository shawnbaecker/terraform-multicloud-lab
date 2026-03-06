variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "lab"
}

variable "prefix" {
  description = "Naming prefix for all resources"
  type        = string
  default     = "bkr"
}