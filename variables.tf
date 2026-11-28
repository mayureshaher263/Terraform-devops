variable "ec2_instance_type"{
  default = "t3.micro"
  type = string
}

variable "ec2_default_root_storage_size" {
  default = 10
  type = number
}

variable "ec2_ami_id" {

  type    = string
  default = "ami-085f9c64a9b75eed5"
}

variable "env" {
  default = "prd"
  type    = string
}
