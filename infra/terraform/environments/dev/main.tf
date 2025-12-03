provider "aws" {
  region = "us-west-2"
}

module "network" {
  source = "../../modules/network"

  vpc_cidr = "10.0.0.0/16"
  public_subnet_cidrs = ["10.0.1.0/24"]
  private_subnet_cidrs = ["10.0.2.0/24"]
}

resource "aws_instance" "dev_instance" {
  ami           = "ami-0c55b159cbfafe1f0" # Example AMI ID
  instance_type = "t2.micro"
  subnet_id     = module.network.public_subnet_id

  tags = {
    Name = "DevInstance"
  }
}

output "instance_id" {
  value = aws_instance.dev_instance.id
}

output "public_ip" {
  value = aws_instance.dev_instance.public_ip
}