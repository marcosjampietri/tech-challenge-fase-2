module "vpc" {
  source               = "./modules/vpc"
  vpc_cidr             = "10.0.0.0/16"
  project_prefix       = "tc3"
  azs                  = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
}

module "ecr" {
  source         = "./modules/ecr"
  project_prefix = "tc3"
}

module "dynamodb" {
  source         = "./modules/dynamodb"
  project_prefix = "tc3"
  table_name     = "tc3-tabelona-dos-eventos"
}

module "sqs" {
  source         = "./modules/sqs"
  project_prefix = "tc3"
  queue_name     = "tc3-filona-dos-eventos"
}

module "eks" {
  source             = "./modules/eks"
  project_prefix     = "tc3"
  cluster_name       = "tc3-clusterzao"
  node_group_name    = "tc3-nodezinhos"
  kubernetes_version = "1.33"
  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
  node_type          = "t3.small"
  desired_size       = 2
  min_size           = 1
  max_size           = 4
}

module "irsa_evaluation" {
  source               = "./modules/irsa"
  project_prefix       = "tc3"
  role_name            = "tc3-rolezona-irsa-evaluation"
  namespace            = "toggle-master"
  service_account_name = "evaluation-sa"
  oidc_provider_arn    = module.eks.oidc_provider_arn
  oidc_provider_url    = module.eks.oidc_provider_url
  policy_arns          = ["arn:aws:iam::aws:policy/AmazonSQSFullAccess"]
}

module "irsa_analytics" {
  source               = "./modules/irsa"
  project_prefix       = "tc3"
  role_name            = "tc3-rolezona-irsa-analytics"
  namespace            = "toggle-master"
  service_account_name = "analytics-sa"
  oidc_provider_arn    = module.eks.oidc_provider_arn
  oidc_provider_url    = module.eks.oidc_provider_url
  policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSQSFullAccess",
    "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess",
  ]
}

module "rds" {
  source            = "./modules/rds"
  project_prefix    = "tc3"
  vpc_id            = module.vpc.vpc_id
  subnet_ids        = module.vpc.private_subnet_ids
  vpc_cidr_block    = "10.0.0.0/16"
  master_username   = "postgres"
  master_password   = "Tc3-Senhona-Forte-2026!"
  instance_class    = "db.t3.micro"
  engine_version    = "16"
  allocated_storage = 20

  databases = {
    auth = {
      identifier = "tc3-dbzao-auth"
      db_name    = "tc3_dbzao_auth"
    }
    flag = {
      identifier = "tc3-dbzao-flag"
      db_name    = "tc3_dbzao_flag"
    }
    targeting = {
      identifier = "tc3-dbzao-targeting"
      db_name    = "tc3_dbzao_targeting"
    }
  }
}

module "elasticache" {
  source         = "./modules/elasticache"
  project_prefix = "tc3"
  vpc_id         = module.vpc.vpc_id
  subnet_ids     = module.vpc.private_subnet_ids
  vpc_cidr_block = "10.0.0.0/16"
  node_type      = "cache.t3.micro"
  engine_version = "7.1"
}