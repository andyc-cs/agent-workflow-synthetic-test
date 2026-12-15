locals {
  common_tags = merge({ "managed-by" = "terraform", "module" = "network" }, var.tags)

<<<<<<< HEAD
  subnet_count = length(var.zones) > 0 ? length(var.zones) : var.subnet_count

  subnet_cidrs = [for index in range(local.subnet_count) : cidrsubnet(var.cidr_block, 8, index)]
=======
  subnet_cidrs = [for index in range(var.subnet_count) : cidrsubnet(var.cidr_block, 8, index)]

  # One private subnet per public subnet at netnum 128 + i, so private subnets never overlap
  # the public ones (netnums 0..N-1).
  private_subnet_cidrs = var.enable_private_networking ? [
    for index in range(length(local.subnet_cidrs)) : cidrsubnet(var.cidr_block, 8, 128 + index)
  ] : []

  private_tags = merge(local.common_tags, { "tier" = "private" })
>>>>>>> f83eeb54c19ace5d57eb48e590dcbb9ddaf62f6b
}

resource "terraform_data" "network" {
  input = {
    name       = var.name
    cidr_block = var.cidr_block
    tags       = local.common_tags
  }
}

resource "terraform_data" "subnet" {
  count = local.subnet_count

  input = {
    name       = "${var.name}-public-${count.index}"    cidr_block = local.subnet_cidrs[count.index]
    network_id = terraform_data.network.id
    tags       = local.common_tags
  }
}

resource "terraform_data" "private_subnet" {
  count = length(local.private_subnet_cidrs)

  input = {
    name       = "${var.name}-private-${count.index}"
    cidr_block = local.private_subnet_cidrs[count.index]
    network_id = terraform_data.network.id
    tags       = local.private_tags
  }
}
