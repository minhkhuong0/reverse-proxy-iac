terraform {
  cloud {
    hostname     = "otf.nhmk.de"
    organization = "default"

    workspaces {
      name = "oci"
    }
  }
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 9.15.0"
    }
  }
}

provider "oci" {
  tenancy_ocid = var.tenancy_ocid
  user_ocid    = var.user_ocid
  fingerprint  = var.fingerprint
  private_key  = var.private_key
  region       = var.region
}
