variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "terraform-lab"
}

variable "servers" {
  description = "Web servers to create"

  type = map(object({
    name          = string
    instance_type = string
  }))

  default = {
    web1 = {
      name          = "terraform-web-1"
      instance_type = "t3.micro"
    }

    web3 = {
      name          = "terraform-web-3"
      instance_type = "t3.micro"
    }
  }
}
