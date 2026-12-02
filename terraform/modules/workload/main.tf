locals {
  # Zones in sorted order; instance i is placed in zone_names[i % n].
  zone_names = sort(keys(var.subnets_by_zone))
  zoned      = length(var.subnets_by_zone) > 0

  baseline_placements = local.zoned ? [] : [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      subnet_id = var.subnet_ids[index % length(var.subnet_ids)]
      zone      = null
    }
  ]

  zoned_placements = !local.zoned ? [] : [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      subnet_id = var.subnets_by_zone[local.zone_names[index % length(local.zone_names)]].id
      zone      = local.zone_names[index % length(local.zone_names)]
    }
  ]

  placements = local.zoned ? local.zoned_placements : local.baseline_placements
}

resource "terraform_data" "workload" {
  input = {
    name       = var.name
    network_id = var.network_id
    placements = local.placements
  }
}
