# Reservado para o opcional 1: parametrizar a infraestrutura com variables.
# No roteiro principal, use os valores literais indicados em cada snippet.
variable "aws_account" {
  description = "Conta AWS do laboratório, usada para validar o provider AWS."
  type        = string
  default     = "852702734554"
}

variable "aws_profile" {
  description = "Perfil AWS CLI para autenticação, usado pelo provider AWS."
  type        = string
  default     = "terraform"
}

variable "frontend_bucket" {
  description = "Nome do bucket S3 para armazenar o state remoto do Terraform."
  type        = string
  default     = "residencia-trilha-foundation-frontend"
}

variable "cloudfront_oac_name" {
  description = "Nome do Origin Access Control (OAC) do CloudFront para o bucket S3."
  type        = string
  default     = "residencia-trilha-foundation-frontend"
}

variable "domain_name" {
  description = "Nome do domínio para o certificado ACM e a zona Route 53."
  type        = string
  default     = "jm3dstudio.com"
}