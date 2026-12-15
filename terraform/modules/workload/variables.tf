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

<<<<<<< HEAD
variable "subnets_by_zone" {
  description = "Subnets keyed by zone (network module output subnets_by_zone). When non-empty, instances are spread round-robin across sorted zones."
  type        = map(object({ id = string, cidr = string }))
  default     = {}
=======
variable "identity_name" {
  description = "Name of the workload identity. Defaults to \"<name>-identity\" when empty."
  type        = string
  default     = ""
>>>>>>> 8a136358203e23e0055b1c219abc359e9296d993
}
