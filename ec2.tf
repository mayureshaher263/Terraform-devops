# Key Pair Login
resource aws_key_pair my_key {
	key_name = "terra-key-ec2"
	public_key = file("terra-key-ec2.pub")
}

#VPC and SG
resource aws_default_vpc default {

}

resource aws_security_group my_security_group {
	name = "automate-sg"
	description = "This will add SG from Terrafrom"
	vpc_id = aws_default_vpc.default.id # Interpolation

	#Inbound Rule
	ingress {
		from_port = 22
		to_port = 22
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
		description = "SSH Open"
	}

	ingress {
		from_port = 80
		to_port = 80
		protocol = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
		description = "HTTP Open"
	}

  ingress {
    from_port = 8000
    to_port = 8000
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Custom Open"
  }

  # Outbound Rule
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1" # Semantically equivalient to all ports
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open"
  }

	tags = {
		Name = "automate_sg"
	 }
}

# EC2 Instance

resource "aws_instance" "my_instance" {
  key_name = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.my_security_group.name]
  instance_type = "t3.micro"
  ami = "ami-0c30b7300f5fb34cd" #Ubuntu

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }

  tags = {
    Name = "Terra_admin_2925-1704"
  }
  
}

