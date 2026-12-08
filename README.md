<p align="center">
  <a href="https://aircloud.com.pl"><img src=".github/assets/banner.png" alt="AIRCLOUD: DevOps, cloud and AI engineering" width="100%"></a>
</p>

# gcp-storage-module

**GCP Cloud Storage Terraform module — parameterised, google 8.x, CI-validated.**

[![CI](https://github.com/AIRCLOUD-PL/gcp-storage-module/actions/workflows/ci.yml/badge.svg)](https://github.com/AIRCLOUD-PL/gcp-storage-module/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/AIRCLOUD-PL/gcp-storage-module?sort=semver)](https://github.com/AIRCLOUD-PL/gcp-storage-module/releases)

Enterprise-grade GCP Cloud Storage module with sane security defaults out of the box.

## Features

✅ **Sane Defaults** - Uniform bucket-level access and public access prevention enabled by default
✅ **Versioning** - Object versioning enabled by default to protect against accidental deletion/overwrite
✅ **Lifecycle Management** - Declarative lifecycle rules: delete, transition storage class, abort incomplete multipart uploads
✅ **Encryption** - Optional customer-managed encryption via Cloud KMS
✅ **All Storage Classes** - STANDARD, NEARLINE, COLDLINE, ARCHIVE
✅ **CI-Validated** - `terraform validate`, `terraform fmt`, security scanning on every change

## Usage

Pin the module to a release tag:

```hcl
module "bucket" {
  source = "git::https://github.com/AIRCLOUD-PL/gcp-storage-module.git?ref=v1.0.0"

  # required inputs
  project_id  = "..."
  bucket_name = "..."
  location    = "..."
}
```

All inputs and outputs are listed in the generated reference below ([Inputs](#inputs), [Outputs](#outputs)). Worked examples live in [`examples/`](examples/).

### Basic Example

```hcl
module "bucket" {
  source = "git::https://github.com/AIRCLOUD-PL/gcp-storage-module.git?ref=v1.0.0"

  project_id  = "my-gcp-project"
  bucket_name = "my-unique-bucket-001"
  location    = "EU"
}
```

### With Lifecycle Rules and Customer-Managed Encryption

```hcl
module "bucket" {
  source = "git::https://github.com/AIRCLOUD-PL/gcp-storage-module.git?ref=v1.0.0"

  project_id  = "my-gcp-project"
  bucket_name = "my-unique-bucket-001"
  location    = "europe-west1"

  storage_class = "STANDARD"

  lifecycle_rules = [
    {
      action_type           = "SetStorageClass"
      action_storage_class  = "COLDLINE"
      condition_age         = 30
    },
    {
      action_type          = "Delete"
      condition_age        = 365
      condition_with_state = "ARCHIVED"
    },
  ]

  kms_key_name = "projects/my-gcp-project/locations/europe-west1/keyRings/my-ring/cryptoKeys/my-key"
}
```

## Security Features

- **Uniform bucket-level access** enabled by default — disables legacy per-object ACLs in favour of IAM.
- **Public access prevention** set to `enforced` by default — blocks public access regardless of IAM/ACL settings.
- **Object versioning** enabled by default — protects against accidental deletion or overwrite.
- **Customer-managed encryption (CMEK)** — optionally encrypt objects with a Cloud KMS key via `kms_key_name`.
- **Validated inputs** — `storage_class`, `public_access_prevention` and `lifecycle_rules[*].action_type` are validated against their known enums at plan time.

## Version

Current version: **v1.0.0**

## License

MIT

## Reference

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_google"></a> [google](#requirement\_google) | ~> 8.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | 8.12.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_storage_bucket.this](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/storage_bucket) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | Globally-unique name of the Cloud Storage bucket | `string` | n/a | yes |
| <a name="input_kms_key_name"></a> [kms\_key\_name](#input\_kms\_key\_name) | Customer-managed Cloud KMS key (self link) used to encrypt objects in this bucket. Leave null to use Google-managed encryption. | `string` | `null` | no |
| <a name="input_lifecycle_rules"></a> [lifecycle\_rules](#input\_lifecycle\_rules) | List of lifecycle rules for the bucket | <pre>list(object({<br/>    action_type          = string<br/>    action_storage_class = optional(string)<br/>    condition_age        = optional(number)<br/>    condition_with_state = optional(string)<br/>  }))</pre> | `[]` | no |
| <a name="input_location"></a> [location](#input\_location) | Location of the bucket, e.g. "EU", "US" (multi-region) or a region such as "europe-west1" | `string` | n/a | yes |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | GCP project ID in which the bucket will be created | `string` | n/a | yes |
| <a name="input_public_access_prevention"></a> [public\_access\_prevention](#input\_public\_access\_prevention) | Public access prevention setting: "enforced" or "inherited" | `string` | `"enforced"` | no |
| <a name="input_storage_class"></a> [storage\_class](#input\_storage\_class) | Default storage class for the bucket: STANDARD, NEARLINE, COLDLINE or ARCHIVE | `string` | `"STANDARD"` | no |
| <a name="input_uniform_bucket_level_access"></a> [uniform\_bucket\_level\_access](#input\_uniform\_bucket\_level\_access) | Enable uniform bucket-level access (security best practice: disables legacy ACLs) | `bool` | `true` | no |
| <a name="input_versioning_enabled"></a> [versioning\_enabled](#input\_versioning\_enabled) | Enable object versioning on the bucket | `bool` | `true` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_bucket_id"></a> [bucket\_id](#output\_bucket\_id) | ID of the Cloud Storage bucket |
| <a name="output_bucket_self_link"></a> [bucket\_self\_link](#output\_bucket\_self\_link) | Self link of the Cloud Storage bucket |
| <a name="output_bucket_url"></a> [bucket\_url](#output\_bucket\_url) | Base URL of the Cloud Storage bucket, in gs://<bucket-name> format |
<!-- END_TF_DOCS -->

---

## Part of the AIRCLOUD GCP module catalog

Browse all modules with usage snippets in the [module catalog](https://aircloud-pl.github.io/) or on [github.com/AIRCLOUD-PL](https://github.com/AIRCLOUD-PL). Built and maintained by [AIRCLOUD](https://aircloud.com.pl): DevOps, cloud and AI engineering. Need a hand with GCP landing zones or platform engineering? See [aircloud.com.pl/consulting](https://aircloud.com.pl/consulting).
