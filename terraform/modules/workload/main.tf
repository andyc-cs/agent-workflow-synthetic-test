locals {
  # Zones in sorted order; when non-empty, instance i is placed in zone i % n.
  sorted_zones = sort(keys(var.subnets_by_zone))
  zone_count   = length(local.sorted_zones)

  placements = [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      zone      = local.zone_count > 0 ? local.sorted_zones[index % local.zone_count] : null
      subnet_id = local.zone_count > 0 ? var.subnets_by_zone[local.sorted_zones[index % local.zone_count]].id : var.subnet_ids[index % length(var.subnet_ids)]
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
