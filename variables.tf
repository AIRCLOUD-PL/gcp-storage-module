variable "project_id" {
  description = "GCP project ID in which the bucket will be created"
  type        = string
}

variable "bucket_name" {
  description = "Globally-unique name of the Cloud Storage bucket"
  type        = string
}

variable "location" {
  description = "Location of the bucket, e.g. \"EU\", \"US\" (multi-region) or a region such as \"europe-west1\""
  type        = string
}

variable "storage_class" {
  description = "Default storage class for the bucket: STANDARD, NEARLINE, COLDLINE or ARCHIVE"
  type        = string
  default     = "STANDARD"
  validation {
    condition     = contains(["STANDARD", "NEARLINE", "COLDLINE", "ARCHIVE"], var.storage_class)
    error_message = "Storage class must be one of: STANDARD, NEARLINE, COLDLINE, ARCHIVE."
  }
}

variable "uniform_bucket_level_access" {
  description = "Enable uniform bucket-level access (security best practice: disables legacy ACLs)"
  type        = bool
  default     = true
}

variable "public_access_prevention" {
  description = "Public access prevention setting: \"enforced\" or \"inherited\""
  type        = string
  default     = "enforced"
  validation {
    condition     = contains(["enforced", "inherited"], var.public_access_prevention)
    error_message = "Public access prevention must be either \"enforced\" or \"inherited\"."
  }
}

variable "versioning_enabled" {
  description = "Enable object versioning on the bucket"
  type        = bool
  default     = true
}

variable "lifecycle_rules" {
  description = "List of lifecycle rules for the bucket"
  type = list(object({
    action_type          = string
    action_storage_class = optional(string)
    condition_age        = optional(number)
    condition_with_state = optional(string)
  }))
  default = []

  validation {
    condition = alltrue([
      for rule in var.lifecycle_rules : contains(["Delete", "SetStorageClass", "AbortIncompleteMultipartUpload"], rule.action_type)
    ])
    error_message = "lifecycle_rules[*].action_type must be one of: Delete, SetStorageClass, AbortIncompleteMultipartUpload."
  }

  validation {
    condition = alltrue([
      for rule in var.lifecycle_rules : rule.action_type != "SetStorageClass" || rule.action_storage_class != null
    ])
    error_message = "lifecycle_rules[*].action_storage_class is required when action_type is \"SetStorageClass\"."
  }
}

variable "kms_key_name" {
  description = "Customer-managed Cloud KMS key (self link) used to encrypt objects in this bucket. Leave null to use Google-managed encryption."
  type        = string
  default     = null
}
