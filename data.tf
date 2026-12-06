data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_vpc" "default" {
  count   = var.is_peering_required ? 1 : 0
  default = true
}

data "aws_route_table" "default" {
  count  = var.is_peering_required ? 1 : 0
  vpc_id = data.aws_vpc.default[0].id

  filter {
    name   = "association.main"
    values = ["true"]
  }
}