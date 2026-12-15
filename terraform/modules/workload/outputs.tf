output "workload_id" {
  description = "Identifier of the workload."
  value       = terraform_data.workload.id
}

output "placements" {
  description = "Instance to subnet placements."
  value       = local.placements
}

output "identity_name" {
  description = "Name of the identity the workload runs under."
  value       = var.identity_name != "" ? var.identity_name : "${var.name}-identity"
}
