
variable "vpc_name" {
   description = "Name of the vpc"
   type = string
   default = "vpc-for-module"
}


variable "vpc_cidr" {
   description = "CIDR block for the vpc"
   type = string
   default = "10.0.0.0/16"
}