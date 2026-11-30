output "bucket_name" {
  description = "Nombre del bucket. Cópialo en backend.tf (raíz del repositorio)."
  value       = aws_s3_bucket.state.bucket
}

output "bucket_region" {
  description = "Región del bucket. Cópiala en backend.tf (raíz del repositorio)."
  value       = var.aws_region
}
