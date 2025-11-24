# deployable_env

a proof-of-concept AWS environment using Terraform. The environment will host a basic web server with proper
network segmentation and security controls.

## Deployment Steps:

1. clone the repo
2. create management ec2 key pair in aws console named `mgmt_key`
2. `terraform init`
3. `terraform apply`

## Design Decisions

1. Use modules that are already available that are close enough to the desired outcome to meet the requirements
1. the items that were not able to be modularized using coalfire modules would be kept as simple as possible
1. Design will adhere as closely to the challenge guidelines as possible while still using available coalfire modules

## Assumptions

1. Account setup beyond the requeirements are out of scope for this exercise
1. https://github.com/Coalfire-CF/terraform-aws-vpc-nfw is a sufficient vpc module for this exercise
1. https://github.com/Coalfire-CF/terraform-aws-ec2/tree/main is a sufficient module for EC2 for this exercise
1. https://github.com/Coalfire-CF/terraform-aws-securitygroup is a sufficient module for security groups
1. no outputs are nessesary or shared state
1. local state is sufficient for this exercise and creation of remote state is unessesary

## Notes

## Improvement Plans

### code style 
1. Terraform state should be managed in s3 instead of locally
1. ASG could be managed through a module, the ALB could be part of that module


## Operational Gaps

### security Gaps

1. Allowing HTTP from the entire internet is risky. A WAF that had regional ip rules and rules to stop bot traffic and known blacklisted IPs would improve security greatly
1. Using Nginx instead of or in addition to Apache would be preferable in a high traffic situation. Using a load balancer already offers some reverse proxying protection, but no caching, and is less secure from a DDOS standpoint. Using something like Cloudfront in front of the load balancer would offer heighetened security as well as faster content delivery and decrease the load on the ec2 instances in high traffic situations. 

### improvement plan

1. a containerized environment with some kind of image building instead of using ec2 and launch templates would be preferable were this project to ever grow in complexity and may have some cost savings depending on the strategy used
1. Reserved and/or spot instances to reduce cost 
1. Route53 & WAF & possibly cloudfront
1. set up vpn and restrict management instance to vpn IPs only

## Runbook

1. See deployment section for deployment notes
1. in the event of an outage that is from the aws side, deploying the env in another region that is not struggling with EC2 at the moment. 
1. in the event of an EC2 that is problematic in the autoscaling group, that EC2 can be shut off and allowed to repopulate via the autoscaling group rules
1. in the even of a problem with the EC2 instance in the management SG, a new EC2 with the same settings can be started and the old one decomissioned
1. there are no s3 resources, so a recovery plan for s3 is not nessesary

## References

1. This is all fairly rudimentary so not many references were used outside of referencing the [Terraform docs](https://registry.terraform.io/providers/hashicorp/aws/latest) and the documentation for the modules that are publicly available on the [coalfire github page](https://github.com/orgs/Coalfire-CF/repositories?q=security)


1. finished plan: [plan](./plan.md)
1. screenshot of finished apply: [apply](./Screenshot_1.png)
1. screenshot of ec2s: [ec2](./Screenshot_2.png)
1. screenshot of asgs: [asg](./Screenshot_3.png)
1. screenshot of vpc: [vpc](./Screenshot_4.png)

## TODO:
1. improve chart

## Chart:



```mermaid
graph TD
    VPC["VPC"]
    
    subgraph Subnet1 [Management]
        EC2["EC2 Instance"]
    end
    
    subgraph Subnet2 [Application]
        ASG["Auto Scaling Group"]
        SG_ASG["SG: ASG Security Group"]
    end
    
    subgraph Subnet3 [Database]
        Reserved["(Unused)"]
    end

    ALB["Application Load Balancer"]
    SG_ALB["SG: ALB Security Group"]

    %% VPC Connections
    VPC --> Subnet1
    VPC --> Subnet2
    VPC --> Subnet3
    VPC --> ALB

    %% Subnet Contents
    Subnet1 --> EC2
    Subnet2 --> ASG
    Subnet3 --> Reserved

    %% ALB and ASG Security Group Connections
    ALB --> SG_ALB
    SG_ASG --> ASG

    %% ALB connects to ASG
    ALB --> ASG

```
