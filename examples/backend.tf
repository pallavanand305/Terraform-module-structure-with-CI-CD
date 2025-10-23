# Example backend configuration for remote state
# Uncomment and configure for production use
# terraform {
#   backend "s3" {
#     bucket         = "your-terraform-state-bucket"
#     key            = "vpc/terraform.tfstate"
#     region         = "us-east-1"
#     encrypt        = true
#     dynamodb_table = "terraform-locks"
#   }
# }