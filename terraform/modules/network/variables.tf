variable "name" {
  description = "Environment name"
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{2,20}$", var.name))
    error_message = "Name must be 2 to 20 lowercase letters, digits, or hyphens."
  }
}

variable "cidr" {
  description = "VPC CIDR block (/16 to /20)"
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr, 0)) && tonumber(split("/", var.cidr)[1]) >= 16 && tonumber(split("/", var.cidr)[1]) <= 20
    error_message = "CIDR must be a valid IPv4 CIDR block with a prefix between /16 and /20."
  }
}

variable "az_count" {
  description = "Number of Availability Zones to use (1 to 3)"
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 1 && var.az_count <= 3
    error_message = "az_count must be between 1 and 3."
  }
}

variable "enable_nat" {
  description = "Enable NAT Gateway for private subnets (costs money)"
  type        = bool
  default     = false
}
