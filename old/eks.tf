resource "aws_eks_cluster" "cluster" {
  count = var.create_cluster ? 1 : 0
  name  = local.cluster_name

  access_config {
    authentication_mode = var.authentication_mode
  }

  role_arn = aws_iam_role.cluster.arn
  version  = 1.34

  vpc_config {
    subnet_ids = [aws_subnet.private[0].id, aws_subnet.private[1].id, aws_subnet.private[2].id]
  }

  #ip_private_subnets     = var.ip_private_subnets
  #ip_public_subnets      = var.ip_public_subnets


  # Ensure that IAM Role permissions are created before and deleted
  # after EKS Cluster handling. Otherwise, EKS will not be able to
  # properly delete EKS managed EC2 infrastructure such as Security Groups.
  depends_on = [
    aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy
  ]
}

locals {

  #cluster_sg = aws_eks_cluster.cluster.vpc_config.security_group_ids
}

locals {
  common_tags = {
    environment = terraform.workspace
  }
  suffix       = substr(sha512(data.aws_caller_identity.current.account_id), 0, 8)
  cluster_name = "${var.cluster_root}-${local.suffix}"
}

output "suffix" {
  value = local.suffix
}

resource "aws_iam_role" "cluster" {
  name = "eks-${local.cluster_name}"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "cluster_AmazonEKSClusterPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.cluster.name
}
