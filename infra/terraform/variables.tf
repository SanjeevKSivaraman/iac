variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "bucket_name_prefix" {
  description = "Prefix for the S3 bucket name (bucket name will be prefix-environment-random)"
  type        = string
  default     = "sample-app"
}

variable "environment" {
  description = "Environment (dev, staging, production)"
  type        = string
}
