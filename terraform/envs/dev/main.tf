
terraform {
  backend "s3" {
    bucket = "REPLACE_WITH_YOUR_TFSTATE_BUCKET"
    key    = "three-tier/dev/terraform.tfstate"
    region = "us-east-1"
    dynamodb_table = "REPLACE_WITH_DYNAMODB_TABLE"
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "../modules/vpc"
  name = "three-tier"
  vpc_cidr = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24","10.0.2.0/24","10.0.3.0/24"]
  private_subnets = ["10.0.10.0/24","10.0.11.0/24","10.0.12.0/24"]
  azs = ["us-east-1a","us-east-1b","us-east-1c"]
}

module "eks" {
  source = "../modules/eks"
  cluster_name = "three-tier-cluster"
  k8s_version = "1.26"
  private_subnets = module.vpc.private_subnet_ids
  vpc_id = module.vpc.vpc_id
}

module "rds" {
  source = "../modules/rds"
  name = "three-tier"
  subnet_ids = module.vpc.private_subnet_ids
  security_group_ids = []
  password = "CHANGE_ME_TO_SECRET"
}
