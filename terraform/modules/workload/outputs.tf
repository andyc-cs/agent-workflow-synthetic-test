output "workload_id" {
  description = "Identifier of the workload."
  value       = terraform_data.workload.id
}

output "placements" {
  description = "Instance to subnet placements."
  value       = local.placements
}
