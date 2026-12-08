run "greets_by_name" {
  command = plan

  variables {
    name = "world"
  }

  assert {
    condition     = terraform_data.greeting.input == "Hello, world"
    error_message = "The greeting doesn't use the name given."
  }
}
