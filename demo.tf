# Demo Terraform module that doesn't require providers
# This creates local outputs and data sources

# Create some local values to demonstrate functionality
locals {
  created_at   = timestamp()
  random_id    = substr(sha256("${var.injected_variable}${local.created_at}"), 0, 8)
}

variable "injected_variable" {
  description = "The injected variable"
  type        = string
  default     = "default-value"
}

output "injected_variable" {
  description = "The variable injected by the caller"
  value       = var.injected_variable
}

output "created_at" {
  description = "Timestamp when this was created"
  value       = local.created_at
}

output "random_id" {
  description = "A deterministic ID based on project and timestamp"
  value       = local.random_id
}
