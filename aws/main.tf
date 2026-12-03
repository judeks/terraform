

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  vpc_name = "my-vpc"
}

module "subnet" {
  source            = "./modules/subnet/"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = "10.0.1.0/24"
  availability_zone = "us-east-1a"
  subnet_name       = "my-subnet"
}

module "prod-workload" {
  source = "./modules/ec2"
  vpc_id = module.vpc.vpc_id
  subnet_id = module.subnet.subnet_id
  ami_id = "ami-0c55b159cbfafe1f0" # Replace with your desired AMI ID
  instance_type = "t2.micro"
  instance_name = "my-web-server"
}


module "-workload" {
  source = "./modules/ec2"
  vpc_id = module.vpc.vpc_id
  subnet_id = module.subnet.subnet_id
  ami_id = "ami-0c55b159cbfafe1f0" # Replace with your desired AMI ID
  instance_type = "t2.micro"
  instance_name = "my-web-server"
}
