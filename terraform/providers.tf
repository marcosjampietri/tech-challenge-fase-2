provider "aws" {
    region = "us-east-1"

    default_tags {
      tags = {
        Project = "toggle-master-TC-3"
        Environment = "TC-3"
        ManagedBy = "terraform"
      }
    }
  
}