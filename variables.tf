variable "region" {
  description = "AWS region to build in"
  type        = string
  default     = "us-east-2"
}

variable "name" {
  description = "Name used for the cluster and everything around it"
  type        = string
  default     = "gpu-lab"

  validation {
    condition     = can(regex("^[A-Za-z0-9][A-Za-z0-9_-]{0,99}$", var.name))
    error_message = "Use 1 to 100 letters, numbers, hyphens or underscores, starting with a letter or number. That is what EKS accepts for a cluster name."
  }
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version"
  type        = string
  default     = "1.35"

  validation {
    condition     = can(regex("^1\\.[0-9]{2}$", var.kubernetes_version))
    error_message = "Use major.minor like 1.35. EKS does not take a patch number such as 1.35.1."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.20.0.0/16"

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0)) && can(regex("/(1[6-9]|20)$", var.vpc_cidr))
    error_message = "Give a valid CIDR with a prefix from /16 to /20, like 10.20.0.0/16. The subnets are cut from it, and anything smaller leaves them too small for EKS."
  }
}

variable "api_allowed_cidrs" {
  description = "Who may reach the public Kubernetes API. Set this to your own IP, for example [\"203.0.113.7/32\"]."
  type        = list(string)

  validation {
    condition     = length(var.api_allowed_cidrs) > 0 && !contains(var.api_allowed_cidrs, "0.0.0.0/0")
    error_message = "Give at least one CIDR and do not use 0.0.0.0/0."
  }
}

variable "system_instance_types" {
  description = "Instance types for the small always-on node group"
  type        = list(string)
  default     = ["t3.medium"]

  validation {
    condition     = length(var.system_instance_types) > 0
    error_message = "Give at least one instance type for system nodes."
  }
}

variable "gpu_instance_types" {
  description = "Instance types for the GPU node group"
  type        = list(string)
  default     = ["g5.xlarge"]

  validation {
    condition     = length(var.gpu_instance_types) > 0
    error_message = "Give at least one instance type for gpu nodes."
  }
}

variable "gpu_capacity_type" {
  description = "ON_DEMAND or SPOT. Spot is cheaper and fine for training jobs that can restart."
  type        = string
  default     = "SPOT"

  validation {
    condition     = contains(["ON_DEMAND", "SPOT"], var.gpu_capacity_type)
    error_message = "Use ON_DEMAND or SPOT."
  }
}

variable "gpu_max_size" {
  description = "Most GPU nodes the group may ever run"
  type        = number
  default     = 2

  validation {
    condition     = var.gpu_max_size >= 1
    error_message = "gpu_max_size must be at least 1."
  }
}

variable "gpu_desired_size" {
  description = "How many GPU nodes to start with. 0 means no GPU cost until you scale up."
  type        = number
  default     = 0

  validation {
    condition     = var.gpu_desired_size >= 0 && var.gpu_desired_size <= var.gpu_max_size
    error_message = "gpu_desired_size must be between 0 and gpu_max_size."
  }
}
