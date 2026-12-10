# Implemente os outputs state_s3_bucket_id e state_s3_bucket_region do roteiro.
# A frontend stack usará esses valores no backend.tf, depois do apply desta stack.
output "state_s3_bucket_id" {
  value       = aws_s3_bucket.state.id
  description = "ID do bucket S3 para armazenar o state remoto do Terraform."
}

output "state_s3_bucket_region" {
  value       = aws_s3_bucket.state.region
  description = "Região do bucket S3 para armazenar o state remoto do Terraform."
}
