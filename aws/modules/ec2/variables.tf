
variable "vpc_id" {
    type = string
    description = "The ID of vpc"
}

variable "subnet_id" {
    type = string
    description = "The ID of subnet"
}

variable "instance_type" {
    type = string
    description = "The type of instance to create"
    default = "t2.micro"
}

variable "ami_id" {
    type = string
    description = "The ID of the AMI to use for the instance"
    default = "ami-0c55b159cbfafe1f0" # Amazon Linux 2 AMI (HVM), SSD Volume Type
}

variable "instance_name" {
    type = string
    description = "The name of the instance EC2"
    default = "my-instance"
}
