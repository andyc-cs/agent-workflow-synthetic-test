locals {
  zones = sort(keys(var.subnets_by_zone))

  placements = [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      zone      = length(local.zones) > 0 ? local.zones[index % length(local.zones)] : null
      subnet_id = length(local.zones) > 0 ? var.subnets_by_zone[local.zones[index % length(local.zones)]].id : var.subnet_ids[index % length(var.subnet_ids)]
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
