terraform {
  # backend "s3" {
  #    bucket = "simon-terraform-state-bucket"
  #    key    = "prod/terraform.tfstate"
  #    region = "us-east-1"
  #    use_lockfile = true
  # }

  required_version = "1.17.2" # Replace with your installed version
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.74.0"
    }
  }
  
   cloud {    
    organization = "hcp-sim"
    workspaces {
      name = "hcp-sim-wk"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}
