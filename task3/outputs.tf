output "backend_ecr_repository_url" {
  description = "Flask backend ECR repository URL"
  value       = aws_ecr_repository.backend.repository_url
}

output "frontend_ecr_repository_url" {
  description = "Express frontend ECR repository URL"
  value       = aws_ecr_repository.frontend.repository_url
}

output "application_url" {
  description = "Public application URL"
  value       = "http://${aws_lb.main.dns_name}"
}