output "repository_urls" {
  description = "Map of service -> ECR repository URI"
  value       = { for k, r in aws_ecr_repository.main : k => r.repository_url }
}

output "repository_arns" {
  description = "Map of service -> ECR repository ARN"
  value       = { for k, r in aws_ecr_repository.main : k => r.arn }
}