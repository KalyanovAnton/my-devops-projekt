variable "aws_region" {
  type        = string
  description = "AWS region for deployment"
  default     = "us-west-2"
}

variable "bucket_name" {
  type        = string
  description = "S3 bucket name for terraform backend state"
  default     = "dev-ops-kalianov-bucket"
}

variable "dynamodb_table_name" {
  type        = string
  description = "DynamoDB table name for terraform locks"
  default     = "terraform-locks"
}

variable "vpc_cidr_block" {
  type    = string
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  type    = string
  default = "dev-ops-vpc"
}

variable "ecr_name" {
  type    = string
  default = "dev-ops-ecr"
}

variable "cluster_name" {
  type    = string
  default = "eks-cluster-demo"
}

variable "instance_type" {
  type    = string
  default = "t3.medium"
}

variable "desired_size" {
  type    = number
  default = 3
}

variable "max_size" {
  type    = number
  default = 4
}

variable "min_size" {
  type    = number
  default = 2
}


variable "db_username" {
  type        = string
  description = "Master username for PostgreSQL database"
  default     = "dbadmin"
}

variable "db_password" {
  type        = string
  description = "Master password for PostgreSQL database"
  sensitive   = true
}

variable "ecr_repository_name" {
  type        = string
  default     = "dev-ops-ecr"
  description = "Назва нашого ECR репозиторію"
}

variable "db_name" {
  description = "The name of the database"
  type        = string
  default     = "myapp"
}