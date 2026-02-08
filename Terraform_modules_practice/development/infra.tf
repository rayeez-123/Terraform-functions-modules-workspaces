module "dev_vpc_1" {
  source              = "../modules/networking"
  vpc_name            = "aws_dev_vpc"
  vpc_cidr            = "10.0.0.0/16"
  environment         = "development"
  public_subnet_cidr  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  az_name             = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnet_cidr = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
  nat_gw              = module.dev_nat_1.nat_gw
}

module "dev_nat_1" {
  source            = "../modules/nat"
  vpc_name          = module.dev_vpc_1.vpc_name
  public_subnet_ids = module.dev_vpc_1.public_subnet_ids
  igw_gw            = module.dev_vpc_1.igw_gw

}

module "dev_sg_1" {
  source        = "../modules/sg"
  vpc_name      = module.dev_vpc_1.vpc_name
  vpc_id        = module.dev_vpc_1.vpc_id
  service_ports = ["80", "443", "22", "8080", "8443", "3306", "1900", "1443"]
}

module "dev_instances_1" {
  source      = "../modules/compute"
  environment = module.dev_vpc_1.environment
  amis = {
    us-east-1 = "ami-0b6c6ebed2801a5cb"
    us-east-2 = "ami-06e3c045d79fd65d9"
  }
  aws_region         = var.aws_region
  az_name            = module.dev_vpc_1.az_name
  vpc_name           = module.dev_vpc_1.vpc_name
  public_subnet_ids  = module.dev_vpc_1.public_subnet_ids
  private_subnet_ids = module.dev_vpc_1.private_subnet_ids
  sg_id              = module.dev_sg_1.sg_id

}

module "dev_elb_1" {
  source                = "../modules/elb"
  environment           = module.dev_vpc_1.environment
  sg_id                 = module.dev_sg_1.sg_id
  public_instances_ids  = module.dev_instances_1.public_instances_ids
  vpc_id                = module.dev_vpc_1.vpc_id
  private_instances_ids = module.dev_instances_1.private_instances_ids
  public_subnet_ids     = module.dev_vpc_1.public_subnet_ids

}
