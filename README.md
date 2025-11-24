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

TODO:
3. improve chart

Diagram:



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
    ASG --> SG_ASG

    %% ALB connects to ASG
    ALB --> ASG

```
