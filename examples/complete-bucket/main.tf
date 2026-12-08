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
  bucket_name = "example-complete-bucket-001"
  location    = "europe-west1"

  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  versioning_enabled          = true

  lifecycle_rules = [
    {
      action_type          = "SetStorageClass"
      action_storage_class = "COLDLINE"
      condition_age        = 30
    },
    {
      action_type          = "Delete"
      condition_age        = 365
      condition_with_state = "ARCHIVED"
    },
  ]

  # Placeholder: a real Cloud KMS CryptoKey self link, e.g.
  # "projects/example-project/locations/europe-west1/keyRings/example-ring/cryptoKeys/example-key"
  kms_key_name = "projects/example-project/locations/europe-west1/keyRings/example-ring/cryptoKeys/example-key"
}

output "bucket_id" {
  value = module.bucket.bucket_id
}

output "bucket_self_link" {
  value = module.bucket.bucket_self_link
}

output "bucket_url" {
  value = module.bucket.bucket_url
}
