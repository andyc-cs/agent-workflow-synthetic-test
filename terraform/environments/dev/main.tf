terraform {
  required_version = ">= 1.5.0"
}

module "network" {
  source       = "../../modules/network"
  name         = "dev"
  cidr_block   = "10.20.0.0/16"
  subnet_count = 2
  zones        = ["zone-a", "zone-b"]
  tags         = { environment = "dev" }
}

module "workload" {
  source          = "../../modules/workload"
  name            = "api"
  network_id      = module.network.network_id
  subnet_ids      = module.network.subnet_ids
  subnets_by_zone = module.network.subnets_by_zone
  replicas        = 3
}

output "placements" {
  value = module.workload.placements
}
