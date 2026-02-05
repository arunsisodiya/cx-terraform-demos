#!/usr/bin/env bash

export CORALOGIX_API_KEY=$1
export CORALOGIX_ENV=$2
export PATH="$PATH:/Users/arun.singh/bin"  

terraform init
terraform plan -var="coralogix_api_key=$CORALOGIX_API_KEY" -var="coralogix_env=$CORALOGIX_ENV"
terraform apply -var="coralogix_api_key=$CORALOGIX_API_KEY" -var="coralogix_env=$CORALOGIX_ENV"