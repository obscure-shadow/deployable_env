module "asg_sg" {
  source         = "github.com/Coalfire-CF/terraform-aws-securitygroup?ref=v1.0.4" # Path to security group module
  name           = "security_group_asg"                                            # Name assigned inside the module
  tags           = {}
  sg_name_prefix = "asg-"

  vpc_id = module.mgmt_vpc.vpc_id # Associate SG with the created VPC

  ingress_rules = { # Ingress rules allowing inbound HTTPS and SSH traffic
    "allow_https" = {
      ip_protocol = "tcp"
      from_port   = "443"
      to_port     = "443"
      cidr_ipv4   = module.mgmt_vpc.vpc_cidr_block # Allow HTTPS from within the VPC CIDR
    }
    "allow_ssh" = {
      ip_protocol = "tcp"
      from_port   = "22"
      to_port     = "22"
      cidr_ipv4   = module.mgmt_vpc.vpc_cidr_block # Allow SSH from within the VPC CIDR
    }
  }

  egress_rules = {} #assuming no outbound traffic, per instructions
}

module "alb_sg" {
  source         = "github.com/Coalfire-CF/terraform-aws-securitygroup?ref=v1.0.4" # Path to security group module
  name           = "security_group_asg"                                            # Name assigned inside the module
  tags           = {}
  sg_name_prefix = "asg-"

  vpc_id = module.mgmt_vpc.vpc_id # Associate SG with the created VPC

  ingress_rules = { # Ingress rules allowing inbound HTTPS and SSH traffic
    "allow_https" = {
      ip_protocol = "tcp"
      from_port   = "443"
      to_port     = "443"
      cidr_ipv4   = "0.0.0.0/0" # Allow HTTPS from internet
    }
  }

  egress_rules = { # Egress rules allowing all outbound traffic
    "allow_all_egress" = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0" # Allow all outbound traffic to anywhere
      description = "Allow all egress"
    }
  }
}