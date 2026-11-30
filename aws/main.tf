# Get information about the current region
data "aws_region" "current" {}


locals {
  tags = {
    Environment = var.environment
    Project     = var.project_name
    Owner       = "infrastructure"
    CostCenter  = "cc-12345"
    Region      = data.aws_region.current.region
    ManagedBy   = "Terraform"
  }

  ## Common name prefix for resources
  name_prefix = "${var.environment}-"
}

resource "aws_subnet" "subnet_foreach" {
  for_each          = var.subnet_config
  vpc_id            = aws_vpc.main.id
  cidr_block        = each.value
  availability_zone = var.subnet_azs[each.key]

  tags = {
    Name = "subnet-${each.key}"
    Tier = "standard"
  }
}

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(
    local.tags, {
      Name = "${local.name_prefix}vpc-${data.aws_region.current.region}"
    }
  )
}

resource "aws_subnet" "subnet" {
  count             = 3
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.subnet_cidr_blocks[count.index]
  availability_zone = var.availability_zones[count.index]
  tags = {
    Name = "subnet-${count.index + 1}"
  }
}


resource "aws_security_group" "web" {
  name        = "${local.name_prefix}web-sg" # <-- update value here
  description = "Allow web traffic"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    local.tags, {
      Name = "${local.name_prefix}web-sg" # <-- update value here
    }
  )
}
