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

variable "backend_bucket" {
  description = "Nome do bucket S3 para armazenar o state remoto do Terraform."
  type        = string
  default     = "residencia-trilha-foundation-state"
}

