locals {
  identity_name = var.identity_name != "" ? var.identity_name : "${var.name}-identity"

  placements = [
    for index in range(var.replicas) : {
      instance  = "${var.name}-${index}"
      subnet_id = var.subnet_ids[index % length(var.subnet_ids)]
    }
  ]
}

resource "terraform_data" "workload" {
  input = {
    name          = var.name
    network_id    = var.network_id
    placements    = local.placements
    identity_name = local.identity_name
  }
}
