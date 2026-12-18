variable "project_prefix" { type = string }
variable "role_name" { type = string }
variable "namespace" { type = string }
variable "service_account_name" { type = string }
variable "oidc_provider_arn" { type = string }
variable "oidc_provider_url" { type = string }
variable "policy_arns" { type = list(string) }