/**
 * # GCP Cloud Storage Module
 *
 * GCP Cloud Storage bucket module with sane enterprise defaults.
 *
 * ## Features
 * - Uniform bucket-level access and public access prevention enabled by default
 * - Object versioning enabled by default
 * - Configurable lifecycle rules (delete, transition storage class, abort incomplete multipart uploads)
 * - Optional customer-managed encryption (Cloud KMS)
 */

resource "google_storage_bucket" "this" {
  name                        = var.bucket_name
  project                     = var.project_id
  location                    = var.location
  storage_class               = var.storage_class
  uniform_bucket_level_access = var.uniform_bucket_level_access
  public_access_prevention    = var.public_access_prevention

  versioning {
    enabled = var.versioning_enabled
  }

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_rules
    content {
      action {
        type          = lifecycle_rule.value.action_type
        storage_class = try(lifecycle_rule.value.action_storage_class, null)
      }

      condition {
        age        = try(lifecycle_rule.value.condition_age, null)
        with_state = try(lifecycle_rule.value.condition_with_state, null)
      }
    }
  }

  dynamic "encryption" {
    for_each = var.kms_key_name != null ? [var.kms_key_name] : []
    content {
      default_kms_key_name = encryption.value
    }
  }
}
