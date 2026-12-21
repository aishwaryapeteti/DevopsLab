terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  backend "s3" {
    bucket = "aishwaryabuckets3"
    key    = "terraform-dev.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  # Configuration options
  region     = var.aws_region
}

provider "azurerm" {
  # Configuration options
}



# resource "aws_ami" "image01" {
#   name                = "terraform-example"
#   virtualization_type = "hvm"
#   root_device_name    = "/dev/xvda"
#   imds_support        = "v2.0" # Enforce usage of IMDSv2. You can safely remove this line if your application explicitly doesn't support it.
#   ebs_block_device {
#     device_name = "/dev/xvda"
#     snapshot_id = "snap-xxxxxxxx"
#     volume_size = 8
#   }
# }

# terraform {
#   required_providers {
#     local = {
#       source  = "hashicorp/local"
#       version = "1.4.0"
#     }
#   }
# }

resource "local_file" "animal" {
  content  = local.content
  filename = "${path.module}/pets.txt"
  file_permission = "0644"
}

resource "aws_s3_bucket" "demo" {
  bucket = "aishwarya-terraform-demo-1218"

  tags = {
    name = "Terraform Demo Bucket"
    Environment = "Dev"
  }
  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_s3_bucket" "existing" {
  bucket = "aishwarya-terraform-demo-1218"
}

locals {
  content = "devops class"
  aws_region = "ap-south-1"

}


# resource "aws_secretsmanager_secret" "demo" {
#   name = "my-demo-secret"
# }

# resource "aws_secretsmanager_secret_version" "demo" {
#   secret_id     = aws_secretsmanager_secret.demo.id
#   secret_string = "Hello DevOps!"
# }


resource "aws_instance" "aishwarya-instance" {
  instance_type = "t3.micro"
}




