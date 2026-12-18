variable "project_prefix" { type = string }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
variable "vpc_cidr_block" { type = string }
variable "master_username" { type = string }
variable "master_password" { type = string }
variable "instance_class" { type = string }
variable "engine_version" { type = string }
variable "allocated_storage" { type = number }

variable "databases" {
  type = map(object({
    identifier = string
    db_name    = string
  }))
}