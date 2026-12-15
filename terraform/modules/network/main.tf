locals {
  common_tags = merge({ "managed-by" = "terraform", "module" = "network" }, var.tags)

<<<<<<< HEAD
  subnet_count = length(var.zones) > 0 ? length(var.zones) : var.subnet_count

  subnet_cidrs = [for index in range(local.subnet_count) : cidrsubnet(var.cidr_block, 8, index)]
=======
  subnet_cidrs = [for index in range(var.subnet_count) : cidrsubnet(var.cidr_block, 8, index)]

  # One private subnet per public subnet, offset into the upper half of the /8 newbits range so
  # they never overlap the public subnets.
  private_subnet_cidrs = var.enable_private_networking ? [
    for index in range(length(local.subnet_cidrs)) : cidrsubnet(var.cidr_block, 8, 128 + index)
  ] : []

  private_tags = merge(local.common_tags, { "tier" = "private" })
>>>>>>> 13fe2f4b94ae92b3528cf914c6304ee240700442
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
    name       = "${var.name}-public-${count.index}"
    cidr_block = local.subnet_cidrs[count.index]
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
