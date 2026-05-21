module "gke" {
  source = "./modules/gke"

  project_id   = var.gcp_project_id
  region       = var.gcp_region
  cluster_name = "${var.cluster_name}-gke"
}

module "eks" {
  source = "./modules/eks"

  cluster_name = "${var.cluster_name}-eks"
  region       = var.aws_region
}

module "hybrid_networking" {
  source = "./modules/hybrid-networking"

  depends_on = [module.gke, module.eks]
}