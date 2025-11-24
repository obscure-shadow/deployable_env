module "ec2_mgmt" {
  source = "github.com/Coalfire-CF/terraform-aws-ec2?ref=v2.1.3"

  name = "management_instance"

  ami               = "ami-08982f1c5bf93d976"
  ec2_instance_type = "t2.micro"

  vpc_id     = module.mgmt_vpc.vpc_id
  subnet_ids = [module.mgmt_vpc.public_subnets["-management-us-east-1a"]]

  ec2_key_pair     = "mgmt_key"
  ebs_kms_key_arn  = module.kms.kms_key_id
  root_volume_size = "50"
  ebs_optimized    = false

    # Security Group Rules
    ingress_rules = {
    "ssh" = {
      ip_protocol = "ssh"
      from_port   = "22"
      to_port     = "22"
      cidr_ipv4   = var.cidr_for_remote_access
      description = "ssh"
    }
  }

  egress_rules = {
    "allow_all_egress" = {
      ip_protocol = "-1"
      from_port   = "0"
      to_port     = "0"
      cidr_ipv4   = "0.0.0.0/0"
      description = "Allow all egress"
    }
  }
  # Tagging
  global_tags = {}
}

resource "aws_launch_template" "ec2_asg" {
  name_prefix            = "ec2_asg"
  image_id               = "ami-08982f1c5bf93d976"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [module.asg_sg.id]
  user_data = filebase64("${path.module}/loader.sh")
}

resource "aws_autoscaling_group" "ec2_asg" {
  desired_capacity    = 2
  max_size            = 6
  min_size            = 2
  vpc_zone_identifier = [module.mgmt_vpc.private_subnets["-application-us-east-1b"]]
  launch_template {
    id      = aws_launch_template.ec2_asg.id
    version = "$Latest"
  }
}