module "kms" {
  source                = "git::https://github.com/Coalfire-CF/terraform-aws-kms.git?ref=v1.1.3"
  resource_prefix       = "ebs"
  kms_key_resource_type = "ebs"
}
