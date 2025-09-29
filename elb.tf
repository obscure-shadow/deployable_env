resource "aws_lb" "test" {
  name               = "test-lb-tf"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [module.asg_sg.id]
  subnets            = [module.mgmt_vpc.public_subnets["-management-us-east-1a"], module.mgmt_vpc.private_subnets["-application-us-east-1b"]]
}

resource "aws_lb_target_group" "asg_target_group" {
  name        = "asg-target-group"
  target_type = "instance"
  port        = 443
  protocol    = "HTTPS"
  vpc_id      = module.mgmt_vpc.vpc_id
}

resource "aws_autoscaling_attachment" "asg_attachment" {
  autoscaling_group_name = aws_autoscaling_group.ec2_asg.id
  lb_target_group_arn    = aws_lb_target_group.asg_target_group.arn
}