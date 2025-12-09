variable "citrixadc_endpoint" {
  type = string
}

variable "citrixadc_username" {
  type    = string
  default = "nsroot"
}

variable "citrixadc_password" {
  type      = string
  sensitive = true
}
