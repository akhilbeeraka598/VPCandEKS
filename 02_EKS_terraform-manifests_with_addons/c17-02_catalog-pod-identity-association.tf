# EKS Pod Identity Association
resource "aws_eks_pod_identity_association" "catalog_secret_pod_identity_association" {
  cluster_name    = aws_eks_cluster.main.name
  namespace       = "default"
  service_account = "catalog-mysql-sa"
  role_arn        = aws_iam_role.catalog_secret_iam_role.arn
}

