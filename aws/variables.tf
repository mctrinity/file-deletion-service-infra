variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for testing file deletions"
  type        = string
  default     = "file-deletion-app-bucket"
}

variable "eks_cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "file-deletion-eks"
}

variable "eks_node_group_size" {
  description = "Number of worker nodes in EKS node group"
  type        = number
  default     = 2
}
