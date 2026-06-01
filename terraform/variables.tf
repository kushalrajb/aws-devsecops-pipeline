variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "ami_id" {
  type        = string
  description = "The AMI ID for the EC2 instance (Defaults to Amazon Linux 2)"
  default     = "ami-0c421724a94bba6d6"
}

variable "key_name" {
  type        = string
  description = "Name of your EC2 key pair for SSH access"
  default     = "Devops"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type (t3.medium is recommended to properly support Jenkins + Docker)"
  default     = "t3.medium"
}
