#Key Pair Resource
resource "aws_key_pair" "my_key"{
  key_name = var.key_name
  public_key = file("mykey.pub")
}

# Security Group
resource "aws_security_group" "ec2_sg" {
  name        = "terraform-EC2-SG"
  description = "Security group for EC2 instance"

  ingress {
    description = "Allow SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTP access"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Allow HTTPS access"
    from_port   = 443
    to_port     = 443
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
    Name = "terraform-EC2-SG"
  }
}

# EC2 Instance
resource "aws_instance" "my_ec2" {
# count                  = var.instance_count
  for_each               = var.instances
  ami                    = each.value.ami_id
  instance_type          = each.value.instance_type
  key_name               = aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  user_data = each.key == "ubuntu" ? file("webscript.sh") : file("webscript2.sh")
 
  tags = {
    Name = each.key
  }
}


# Output
output "ec2_public_ip" {
  description = "Public IP of the ec2 instance"
  value       = { for name, inst in aws_instance.my_ec2 : name => inst.public_ip } 

}
 
