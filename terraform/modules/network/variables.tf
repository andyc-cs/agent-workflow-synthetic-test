variable "name" {
  description = "Name prefix for network resources."
  type        = string
}

variable "cidr_block" {
  description = "Primary CIDR block for the network."
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block must be a valid IPv4 CIDR."
  }
}

variable "subnet_count" {
  description = "Number of public subnets to create."
  type        = number
  default     = 2

  validation {
    condition     = var.subnet_count >= 1 && var.subnet_count <= 6
    error_message = "subnet_count must be between 1 and 6."
  }
}

<<<<<<< HEAD
variable "zones" {
  description = "Availability zone names. When non-empty, one public subnet is created per zone, in the given order, and subnet_count is ignored."
  type        = list(string)
  default     = []

  validation {
    condition     = length(distinct(var.zones)) == length(var.zones)
    error_message = "zone names must be unique"
  }

  validation {
    condition     = length(var.zones) <= 6
    error_message = "zones must contain at most 6 zones."
  }
=======
variable "enable_private_networking" {
  description = "Create one private subnet per public subnet when true."
  type        = bool
  default     = false
>>>>>>> 89e35f61b0baf5d591a913085787f53e1fe578c3
}

variable "tags" {
  description = "Tags applied to every network resource."
  type        = map(string)
  default     = {}
}
