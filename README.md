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
