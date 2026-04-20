terraform{
   required_version = "~> 1.5.0"

   required_providers {
      aws = {
       source = "hashicorp/aws"
       version = "~> 6.0"
       }
  }
}

provider "aws" {
   region = var.region
   assume_role = {
     role_arn = var.role_arn
     session_name = jenkins-${var.environment}
     }
}

   
