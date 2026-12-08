terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.0"
    }
  }
}

provider "google" {
  project = "example-project"
}

module "bucket" {
  source = "../.."

  project_id  = "example-project"
  bucket_name = "example-basic-bucket-001"
  location    = "EU"

  # Defaults: versioning on, uniform bucket-level access on,
  # public access prevention enforced, no lifecycle rules.
}

output "bucket_id" {
  value = module.bucket.bucket_id
}

output "bucket_url" {
  value = module.bucket.bucket_url
}
