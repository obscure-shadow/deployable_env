module "mgmt_vpc" {
  source   = "git::https://github.com/Coalfire-CF/terraform-aws-vpc-nfw.git?ref=v3.0.8"
  vpc_name = "example-mgmt"
  cidr     = "10.1.0.0/16"
  azs      = [data.aws_availability_zones.available.names[0], data.aws_availability_zones.available.names[1]]

  subnets = [
    {
      tag               = "management"
      cidr              = "10.1.0.0/24"
      type              = "public"
      availability_zone = "us-east-1a"
    },
    {
      tag               = "application"
      cidr              = "10.1.1.0/24"
      type              = "private"
      availability_zone = "us-east-1b"
    },
    {
      tag               = "backend"
      cidr              = "10.1.2.0/24"
      type              = "private"
      availability_zone = "us-east-1a"
    }
  ]

  single_nat_gateway     = false
  enable_nat_gateway     = true
  one_nat_gateway_per_az = true
  enable_vpn_gateway     = false
  enable_dns_hostnames   = true

  flow_log_destination_type              = "cloud-watch-logs"
  cloudwatch_log_group_retention_in_days = 30

}

data "aws_availability_zones" "available" {}

