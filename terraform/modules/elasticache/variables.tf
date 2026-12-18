variable "project_prefix" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "vpc_cidr_block" { type = string }
variable "node_type" { type = string }
variable "engine_version" { type = string }