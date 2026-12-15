variable "name" {
  description = "Workload name."
  type        = string
}

variable "network_id" {
  description = "Network the workload attaches to (network module output network_id)."
  type        = string
}

variable "subnet_ids" {
  description = "Subnets the workload is spread across (network module output subnet_ids)."
  type        = list(string)
}

variable "replicas" {
  description = "Number of workload instances."
  type        = number
  default     = 2
}

variable "subnets_by_zone" {
  description = "Zone name to subnet ID and CIDR (network module output subnets_by_zone). When non-empty, instances are spread round-robin across the sorted zones."
  type = map(object({
    id   = string
    cidr = string
  }))
  default = {}
}

variable "identity_name" {
  description = "Name of the identity the workload runs under. Empty means \"<name>-identity\"."
  type        = string
  default     = ""
}
