module "EC2" {
  source         = "./modules/ec2"
  security_group = [module.security_group.sg]
  subnetid       = module.vpc.subnetid
}


module "vpc" {
  source = "./modules/vpc"
}

module "security_group" {
  source = "./modules/securitygroup"
  vpc_id = module.vpc.vpc_id
}
