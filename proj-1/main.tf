module "vpc" {
  source = "./modules/vpc"
  env    = var.env
}

module "security_group" {
  source = "./modules/security_group"

  env    = var.env
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source = "./modules/ec2"

  env            = var.env
  instance_type  = var.instance_type
  security_group = module.security_group.sg_id
  subnet_id      = module.vpc.subnet_id
}

module "s3" {
  source = "./modules/s3"

  env         = var.env
  bucket_name = var.bucket_name
}