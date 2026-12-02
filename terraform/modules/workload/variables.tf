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
  description = "Map of zone name to that zone's subnet ID and CIDR (network module output subnets_by_zone). When non-empty, instances are spread round-robin across zones in sorted order."
  type = map(object({
    id   = string
    cidr = string
  }))
  default = {}
}
