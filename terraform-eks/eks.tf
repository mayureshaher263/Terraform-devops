module "eks" {

  #Import Module Template
  source  = "terraform-aws-modules/eks/aws"
  version = "21.30.2"

  # Cluster Info (Control Plane)
  name                   = local.name
  kubernetes_version = "1.33"
  endpoint_public_access = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  addons = {

    vpc-cni = {
      most_recent = true
    }

    kube-proxy = {
      most_recent = true
    }

    coredns = {
      most_recent = true
    }
  }

  #Control Plane Network
  control_plane_subnet_ids = module.vpc.intra_subnets

  # Managing nodes in the cluster
  eks_managed_node_groups = {
    eks-cluster-ng = {
      instance_types = ["t3.small"]

      min_size     = 2
      max_size     = 3
      desired_size = 2

      capacity_type = "SPOT"
    }
  }

  enable_cluster_creator_admin_permissions = true

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}
