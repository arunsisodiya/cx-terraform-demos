terraform {
  required_providers {
    coralogix = {
      version = "~>3.0"
      source  = "coralogix/coralogix"
    }
  }
}

provider "coralogix" {
  api_key = var.coralogix_api_key
  env     = var.coralogix_env
}