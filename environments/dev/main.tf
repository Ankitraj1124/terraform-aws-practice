#AMI 
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}




#VPC child modulecall
module "vpc" {
  source = "../../modules/vpc"

  name        = "dev"
  environment = var.environment

  vpc_cidr = "10.20.0.0/16"

  public_subnet_cidrs = [
    "10.20.1.0/24",
    "10.20.2.0/24"
  ]
  availability_zones = [
    "ap-southeast-2a",
    "ap-southeast-2b"
  ]
}




#EC2 child module call
module "ec2" {
  source = "../../modules/ec2"

  name        = "dev-ec2"
  environment = var.environment

  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_ids[0]

  instance_type = "t3.micro"
  ami_id        = data.aws_ami.amazon_linux.id

  key_name         = "dev-ec2-key"
  allowed_ssh_cidr = "152.59.29.106/32"

  user_data = file("${path.module}/../../modules/ec2/user_data.sh")
}

# Second EC2 instance in public subnet 2
module "ec2_b" {
  source = "../../modules/ec2"

  name        = "dev-ec2-b"
  environment = var.environment

  vpc_id    = module.vpc.vpc_id
  subnet_id = module.vpc.public_subnet_ids[1]

  instance_type = "t3.micro"
  ami_id        = data.aws_ami.amazon_linux.id

  key_name         = "dev-ec2-key"
  allowed_ssh_cidr = "152.59.29.106/32"

  user_data = file("${path.module}/../../modules/ec2/user_data.sh")
}




#Get the AWS account ID
data "aws_caller_identity" "current" {}


# Call the S3 child module
module "s3" {
  source = "../../modules/s3"

  bucket_name = "ankit-dev-storage-${data.aws_caller_identity.current.account_id}"

  environment        = var.environment
  versioning_enabled = true
}



#call the Lamda child module 
module "lambda" {
  source = "../../modules/lambda"

  function_name = "dev-hello-lambda"
  environment   = var.environment

  runtime = "python3.12"
  handler = "lambda_function.lambda_handler"

  timeout     = 10
  memory_size = 128
}



#Call the ALB module from DEV
module "alb" {
  source = "../../modules/alb"

  name        = "dev"
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.public_subnet_ids

  target_instance_ids = [
    module.ec2.instance_id,
    module.ec2_b.instance_id
  ]
}



resource "aws_vpc_security_group_ingress_rule" "allow_alb_http" {
  for_each = toset([
    module.ec2.security_group_id,
    module.ec2_b.security_group_id
  ])

  security_group_id            = each.value
  referenced_security_group_id = module.alb.security_group_id

  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"

  description = "Allow HTTP traffic from ALB"
}





