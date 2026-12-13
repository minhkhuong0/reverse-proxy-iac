variable "region" {
  type        = string
  description = "Region for the resource deployment"
  default     = "eu-frankfurt-1"
}

variable "tenancy_ocid" {
  type        = string
  description = "Tenancy's OCID"
}

variable "user_ocid" {
  type        = string
  description = "User's OCID"
}

variable "compartment_ocid" {
  type        = string
  description = "Compartment OCID (same as tenancy for root compartment)"
}

variable "private_key" {
  type        = string
  description = "Private API key"
}

variable "fingerprint" {
  type        = string
  description = "Fingerprint of key pair"
}

variable "ssh_public_keys" {
  type        = string
  description = "Authorized SSH keys"
}
