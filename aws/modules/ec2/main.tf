
resource "aws_security_group" "sg" {

  name        = "allow-ssh"
  description = "Allow SSH access from anywhere (0.0.0.0/0)"
  vpc_id      =  var.vpc_id# Replace with your target VPC ID or reference

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow-ssh"
  }
}


resource "aws_instance" "instance" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  security_groups = [aws_security_group.sg.name]
  associate_public_ip_address = true

  tags = {
    Name = var.instance_name
  }
}   
