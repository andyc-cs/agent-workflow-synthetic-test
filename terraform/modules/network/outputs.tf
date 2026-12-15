output "network_id" {
  description = "Identifier of the network."
  value       = terraform_data.network.id
}

output "cidr_block" {
  description = "Primary CIDR block of the network."
  value       = var.cidr_block
}

output "subnet_ids" {
  description = "Identifiers of the public subnets."
  value       = terraform_data.subnet[*].id
}

output "subnet_cidrs" {
  description = "CIDR blocks of the public subnets, in subnet order."
  value       = local.subnet_cidrs
}

<<<<<<< HEAD
output "subnets_by_zone" {
  description = "Map of zone name to that zone's public subnet ID and CIDR. Empty when zones is empty."
  value = {
    for index, zone in var.zones : zone => {
      id   = terraform_data.subnet[index].id
      cidr = local.subnet_cidrs[index]
    }
  }
=======
output "private_subnet_ids" {
  description = "Identifiers of the private subnets (empty when private networking is disabled)."
  value       = terraform_data.private_subnet[*].id
}

output "private_subnet_cidrs" {
  description = "CIDR blocks of the private subnets, in subnet order (empty when disabled)."
  value       = local.private_subnet_cidrs
>>>>>>> 13fe2f4b94ae92b3528cf914c6304ee240700442
}
