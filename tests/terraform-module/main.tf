terraform {
  required_version = ">= 1.17.0"
}

variable "name" {
  description = "Name the greeting is for."
  type        = string
}

resource "terraform_data" "greeting" {
  input = "Hello, ${var.name}"
}

output "greeting" {
  description = "The greeting built from the name."
  value       = terraform_data.greeting.input
}
