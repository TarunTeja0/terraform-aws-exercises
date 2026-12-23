terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-lab-tfstate-2c9a98826c8b349f4d4fd6e8de"
    key          = "terraform-aws-lab/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
