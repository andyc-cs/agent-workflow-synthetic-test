locals {
  # Zone names in sorted order; instance i goes to zone_names[i % length(zone_names)].
  zone_names = sort(keys(var.subnets_by_zone))
  zone_count = length(local.zone_names)

  placements = [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      zone      = local.zone_count > 0 ? local.zone_names[index % max(local.zone_count, 1)] : null
      subnet_id = local.zone_count > 0 ? var.subnets_by_zone[local.zone_names[index % max(local.zone_count, 1)]].id : var.subnet_ids[index % max(length(var.subnet_ids), 1)]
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
