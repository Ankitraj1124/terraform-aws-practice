
variable "name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID where EC2 will launch"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to connect through SSH"
  type        = string
}
variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}


variable "user_data" {
  description = "Bootstrap script executed when the EC2 instance launches"
  type        = string
  default     = null
}