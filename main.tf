provider "aws"{
    region = "ap-south-1"
}

resource "aws_security_group" "demo_sg"{
    name         =  "demo-sg"
    description  = "Demo SG for drift detection"


    ingress {
        from_port    = 22
        to_port      = 22
        protocol     = "tcp"
        cidr_blocks  = ["0.0.0.0/0"]
    }

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}

# Generate a new SSH key pair
resource "tls_private_key" "demo_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

# Create AWS key pair using the public key
resource "aws_key_pair" "demo_key" {
  key_name   = "demo-keypair-${random_id.random_suffix.hex}"
  public_key = tls_private_key.demo_key.public_key_openssh
}

# Random suffix to make key unique
resource "random_id" "random_suffix" {
  byte_length = 2
}
#EC2 instance 

resource "aws_instance" "demo_instance" {
    instance_type = var.instance_type
    key_name      = aws_key_pair.demo_key.key_name
    security_groups = [aws_security_group.demo_sg.name]

    tags ={
        Name = "DemoInstance"
    } 
}