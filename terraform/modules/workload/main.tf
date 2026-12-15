locals {
  identity_name = var.identity_name != "" ? var.identity_name : "${var.name}-identity"

  # Zones in sorted order; instance i goes to zone sorted_zones[i % n] when zones are given.
  sorted_zones = sort(keys(var.subnets_by_zone))

  placements = [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      zone      = length(local.sorted_zones) > 0 ? local.sorted_zones[index % length(local.sorted_zones)] : null
      subnet_id = (
        length(local.sorted_zones) > 0
        ? var.subnets_by_zone[local.sorted_zones[index % length(local.sorted_zones)]].id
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
