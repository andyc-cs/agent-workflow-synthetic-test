output "workload_id" {
  description = "Identifier of the workload."
  value       = terraform_data.workload.id
}

output "placements" {
  description = "Instance to subnet placements: instance, subnet_id and zone (zone is null when subnets_by_zone is empty)."
  value       = local.placements
}
