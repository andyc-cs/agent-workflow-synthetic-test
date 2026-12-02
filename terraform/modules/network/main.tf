locals {
  public_count = length(var.zones) > 0 ? length(var.zones) : var.subnet_count
  common_tags = merge({ "managed-by" = "terraform", "module" = "network" }, var.tags)

  subnet_cidrs = [for index in range(local.public_count) : cidrsubnet(var.cidr_block, 8, index)]
}

resource "terraform_data" "network" {
  input = {
    name       = var.name
    cidr_block = var.cidr_block
    tags       = local.common_tags
  }
}

resource "terraform_data" "subnet" {
  count = local.public_count

  input = {
    name       = "${var.name}-public-${count.index}"
    zone       = length(var.zones) > 0 ? var.zones[count.index] : null
    cidr_block = local.subnet_cidrs[count.index]
    network_id = terraform_data.network.id
    tags       = local.common_tags
  }
}
