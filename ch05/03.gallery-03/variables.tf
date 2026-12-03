variable "infra_db_password" {
  type      = string
  sensitive = true

  validation {
    condition     = length(replace(var.infra_db_password, "/[[:cntrl:]]/", "")) >= 8
    error_message = "db_password는 제어 문자를 제외하고 8자 이상이어야 합니다."
  }
}
