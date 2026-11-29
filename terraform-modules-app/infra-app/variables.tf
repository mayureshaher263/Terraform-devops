variable "env" {
  description = "env for infra"
  type = string
}

variable "bucket_name" {
  description = "bucket name for infra"
  type = string
}

variable "instance_count" {
  description = "no. of instances in the env"
  type = number
}

variable "instance_type" {
  description = "type of instance"
  type = string
}

variable "ec2_ami_id" {
  description = "AMI ID of the instance"
  type = string
}

variable "hash_key" {
  description = "Hash-key for Dynamodb table"
  type = string 
}
