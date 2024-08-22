include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules//."
}

inputs = {
  environment         = "prod"
  cluster_name        = "prod-eks-cluster"
  cluster_version     = "1.29"
  vpc_cidr            = "10.1.0.0/16"
  aws_region          = "us-east-1"
  enable_karpenter    = true
  node_instance_types = ["m6i.xlarge", "m6i.2xlarge"]
  node_desired_size   = 3
  node_min_size       = 3
  node_max_size       = 20
}
