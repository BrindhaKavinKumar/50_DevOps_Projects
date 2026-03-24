module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
  environment        = var.environment
  common_tags        = var.common_tags


}

module "sg" {
  source      = "../../modules/sg"
  vpc_id      = module.vpc.vpc_id
  environment = var.environment
  common_tags = var.common_tags

}

module "ec2" {
  source = "../../modules/ec2"

  ami               = var.ami
  instance_type     = var.instance_type
  key_name          = var.key_name
  subnet_id         = module.vpc.public_subnet_id
  security_group_id = module.sg.security_group_id
  environment       = var.environment
  common_tags       = var.common_tags

}

module "s3" {
  source = "../../modules/s3"

  bucket_name = var.bucket_name
  environment = var.environment
  common_tags = var.common_tags
}