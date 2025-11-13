
variable "cluster_name" {}
variable "k8s_version" {}
variable "private_subnets" { type = list(string) }
variable "vpc_id" {}
variable "node_desired_capacity" { default = 2 }
variable "node_min_capacity" { default = 1 }
variable "node_max_capacity" { default = 3 }
variable "node_instance_type" { default = "t3.medium" }
