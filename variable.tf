#AWS Region 

variable "aws_region" {
  description = "AWS Region where our resource will get created"
  type = string
  default = "ap-south-1"
}

#EC2 Instance type

variable "instance_type"{
  description = "EC2 Instance Type"
  type = string 
  default = "t3.micro"
}

#Key Pair Name

variable "key_name"{
  description = "Key pair name for Ec2 login"
  type = string
  default = "terraform-key"
}

#AMI ID 

variable "ami_id"{
  description = "AMI ID for EC2 instance"
  type = string
  default = "ami-02b8269d5e85954ef"
}

#Security group name 

variable "security_group_name" {
  description = "Name of security group"
  type = string
  default = "terraform-ec2-sg"
}

#Instance Count 

#variable "instance_count" {
#  description = "Multiple EC2 instances will be created"
#  type = number
#  default = 2
#}

#Variable for for_each 

variable "instances" {
  description = "Map of instances name => { ami_id, instance_type, user_data_file }"
  type        = map(object({
  ami_id    = string 
  instance_type = string 
}))
 default = {
  ubuntu = {
   ami_id = "ami-02b8269d5e85954ef"
   instance_type = "t3.micro"
   user_data_file = "webscript.sh"
  }
  amazon_linux = {
    ami_id = "ami-0d176f79571d18a8f"
    instance_type = "t3.micro"
    user_data_file = "webscript2.sh"
   }
  }
 }

