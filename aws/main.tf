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


#go back to previous version
resource "aws_subnet" "app" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  tags = {
    Name = "lab-subnet"
  }
}


# moved {
#   from = module.network.aws_subnet.app
#   to  = aws_subnet.app
# }

#replace
/* module "network" {
  source = "./modules/network"
  vpc_id = aws_vpc.main.id
}

moved{ 
  from = aws_subnet.app
  to   = module.network.aws_subnet.app
} */

/* resource "aws_route_table" "main_route_table" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.tags, {
      Name = "${local.name_prefix}main-route-table"
    }
  )
} */

/* removed {
  from = aws_route_table.main_route_table
  lifecycle {
    destroy = true
  } # destroy it in real-world infra
} */


import {
  to = aws_subnet.app
  id = "subnet-0252438e4bec85dfa"
}

resource "aws_security_group" "app" {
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



# moved {
#   from = aws_security_group.web
#   to   = aws_security_group.app
# }



