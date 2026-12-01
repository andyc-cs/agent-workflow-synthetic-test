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

variable "identity_name" {
  description = "Name of the identity the workload runs under. Defaults to \"<name>-identity\" when empty."
  type        = string
  default     = ""
}
