# deployable_env

a proof-of-concept AWS environment using Terraform. The environment will host a basic web server with proper
network segmentation and security controls.

## Deployment Steps:

1. clone the repo
2. create management ec2 key pair in aws console named `mgmt_key`
2. `terraform init`
3. `terraform apply`

## Notes

Improvements in style:
1. Terraform state should be managed in s3 instead of locally
2. ASG could be managed through a module, the ALB could be part of that module

TODO:
1. all of this is a bit untested connection wise, just doing what seems to make sense, but more thorough testing is surely needed, and some adjustments probably need to be made
2. need to add startup script to ASG to automate the installation of apache
3. restrict management instance to single ip
3. analysis of everything needs to be done once finished to asses security improvements
3. improve chart

Diagram:

```mermaid
architecture-beta
    group vpc(cloud)[VPC]
    group subnet1(cloud)[application subnet] in vpc
    group subnet2(cloud)[managment subnet] in vpc
    service mgmt-ec2(server)[management instance] in subnet2
    group asg(server)[ASG] in subnet1
    service server1(server)[server 1] in asg
    service server2(server)[server 2] in asg
    group subnet3(cloud)[backend subnet] in vpc
    service alb(server)[ALB] in vpc

    
```