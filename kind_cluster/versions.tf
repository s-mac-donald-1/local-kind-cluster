# module: a minimum version, so callers have room
terraform {
  required_version = ">= 1.5"
  required_providers {
    kind = {
      source  = "tehcyx/kind"
      version = ">= 0.13"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.0"
    }
  }
}
