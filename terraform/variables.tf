variable "project_name" {
  description = "Name used to prefix resources"
  type        = string
  default     = "devops-demo"
}

variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "environment" {
  description = "Environment name (staging, production)"
  type        = string
  default     = "staging"
}

variable "node_instance_types" {
  description = "EC2 instance types for the EKS node group"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_min_size" {
  type    = number
  default = 1
}

variable "node_max_size" {
  type    = number
  default = 4
}

variable "node_desired_size" {
  type    = number
  default = 2
}

variable "use_spot_instances" {
  description = "Use Spot instances to reduce cost (recommended for staging/non-critical workloads)"
  type        = bool
  default     = true
}
