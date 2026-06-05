module "vpc" {
  source = "./modules/vpc"

  project_name = "enterprise-devops"
  vpc_cidr     = "10.0.0.0/16"

  public_subnet_cidrs = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnet_cidrs = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  availability_zones = [
    "us-east-2a",
    "us-east-2b"
  ]
}

module "security_group" {
  source = "./modules/security-group"

  project_name = "enterprise-devops"
  vpc_id       = module.vpc.vpc_id
  my_ip        = "102.93.11.120/32"
}

module "ec2" {
  source = "./modules/ec2"

  project_name      = "enterprise-devops"
  ami_id            = "ami-078f95be0757084a3"
  instance_type     = "t3.micro"
  key_name          = "DevopsKP"
  public_subnet_id  = module.vpc.public_subnet_ids[0]
  private_subnet_id = module.vpc.private_subnet_ids[0]
  bastion_sg_id     = module.security_group.bastion_sg_id
  app_sg_id         = module.security_group.app_sg_id
}