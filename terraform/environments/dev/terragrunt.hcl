include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules//."
}

inputs = {
  environment         = "dev"
  cluster_name        = "dev-eks-cluster"
  cluster_version     = "1.29"
  vpc_cidr            = "10.0.0.0/16"
  aws_region          = "us-east-1"
  enable_karpenter    = true
  node_instance_types = ["m6i.large"]
  node_desired_size   = 2
  node_min_size       = 2
  node_max_size       = 5
}
