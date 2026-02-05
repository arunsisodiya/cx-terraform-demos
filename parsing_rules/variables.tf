variable "coralogix_api_key" {
  description = "The API key for the Coralogix API"
  type        = string
  sensitive   = true
}

variable "coralogix_env" {
  description = "The environment for the Coralogix API"
  type        = string
  default     = "EU2"
}