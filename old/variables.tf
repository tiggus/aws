variable "ip_cidr_range" {
  type    = string
  default = "10.0.0.0/16"
}

variable "ip_private_subnets" {
  default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  type    = list(string)
}

variable "create_vpc" {
  type    = bool
  default = true
}

variable "enable_dns_support" {
  type    = bool
  default = true
}

variable "create_private_subnets" {
  type    = bool
  default = true
}

variable "create_cluster" {
  type    = bool
  default = true
}

variable "cluster_root" {
  type    = string
  default = "aws-eks"
}

variable "authentication_mode" {
  description = "CONFIG_MAP, API or API_AND_CONFIG_MAP"
  type        = string
  default     = "API"
}