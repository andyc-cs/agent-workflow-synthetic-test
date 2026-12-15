locals {
  identity_name = var.identity_name != "" ? var.identity_name : "${var.name}-identity"

  # Zones in sorted order; instances are placed round-robin across them when provided.
  zone_names = sort(keys(var.subnets_by_zone))

  placements = [
    for index in range(var.replicas) : {
      instance = "${var.name}-${index}"
      zone     = length(local.zone_names) > 0 ? local.zone_names[index % length(local.zone_names)] : null
      subnet_id = (
        length(local.zone_names) > 0
        ? var.subnets_by_zone[local.zone_names[index % length(local.zone_names)]].id
        : var.subnet_ids[index % length(var.subnet_ids)]
      )
    }
  ]
}

resource "terraform_data" "workload" {
  input = {
    name       = var.name
    network_id = var.network_id
    placements = local.placements
  }
}
