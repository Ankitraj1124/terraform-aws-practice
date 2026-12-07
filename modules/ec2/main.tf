resource "aws_security_group" "this" {
  name        = "${var.name}-sg"
  description = "Security group for ${var.name}"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  lifecycle {
    ignore_changes = [ingress]
  }
  tags = {
    Name        = "${var.name}-sg"
    Environment = var.environment
  }
}



#EC2 instance 
resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type


  iam_instance_profile = aws_iam_instance_profile.ssm_profile.name



  #to install ngenix
  user_data = var.user_data

  #tells Terraform not to propose updates when the AMI value changes after the instance has been created.
  lifecycle {
    ignore_changes = [
      ami,
      user_data
    ]
  }

  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.this.id]

  key_name                    = var.key_name
  associate_public_ip_address = true

  tags = {
    Name        = var.name
    Environment = var.environment
  }
}


# IAM role for EC2 Systems Manager access
resource "aws_iam_role" "ssm_role" {
  name = "${var.name}-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Environment = var.environment
  }
}

# Attach AWS managed SSM permissions
resource "aws_iam_role_policy_attachment" "ssm_policy" {
  role       = aws_iam_role.ssm_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Create instance profile
resource "aws_iam_instance_profile" "ssm_profile" {
  name = "${var.name}-ssm-profile"
  role = aws_iam_role.ssm_role.name
}
  