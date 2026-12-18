variable "project_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "repositories" {
  description = "Map of repository short-name -> desired name suffix"
  type        = map(string)
  default = {
    auth       = "auth"
    flag       = "flag"
    targeting  = "targeting"
    evaluation = "evaluation"
    analytics  = "analytics"
  }
}