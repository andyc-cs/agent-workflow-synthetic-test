locals {
  # Zone names in sorted order; when non-empty, instance i is placed in zone i % n.
  zones = sort(keys(var.subnets_by_zone))

  placements = [
    for index in range(var.replicas) : length(local.zones) > 0 ? {
      instance  = "${var.name}-${index}"
      subnet_id = var.subnets_by_zone[local.zones[index % length(local.zones)]].id
      zone      = local.zones[index % length(local.zones)]
      } : {
      instance  = "${var.name}-${index}"
      subnet_id = var.subnet_ids[index % length(var.subnet_ids)]
      zone      = null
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
