output "bucket_id" {
  description = "ID of the Cloud Storage bucket"
  value       = google_storage_bucket.this.id
}

output "bucket_self_link" {
  description = "Self link of the Cloud Storage bucket"
  value       = google_storage_bucket.this.self_link
}

output "bucket_url" {
  description = "Base URL of the Cloud Storage bucket, in gs://<bucket-name> format"
  value       = google_storage_bucket.this.url
}
