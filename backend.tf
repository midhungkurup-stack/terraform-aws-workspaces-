terraform {
  backend "s3" {
    bucket         = "midhun-tf-state-539839664650"
    key            = "workspaces-lab/terraform.tfstate"
    region         = "ap-south-2"
    dynamodb_table = "midhun-tf-lock"
    encrypt        = true
  }
}
