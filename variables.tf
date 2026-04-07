# Variables for customization

variable "ovh_endpoint" {
  description = "The endpoint for OVH. Can be `ovh-us` or `ovh-eu`."
  default     = "ovh-us"
  type        = string
  validation {
    condition     = contains(["ovh-us", "ovh-eu"], var.ovh_endpoint)
    error_message = "ovh_endpoint must be one of: ovh-us, ovh-eu."
  }
}

variable "vps_name" {
  description = "Name of the VPS instance"
  type        = string
  default     = "k3s-cluster-1"
}

variable "vps_region" {
  description = "OVH region for the VPS (US, EU)"
  type        = string
  default     = "US"
}

variable "plan_code" {
  description = "OVH plan code for the VPS."
  type        = string
  default     = "vps-2025-model1"
}

variable "OVH_APPLICATION_KEY" {
  description = "OVH application key"
  type        = string
  sensitive   = true
}

variable "OVH_APPLICATION_SECRET" {
  description = "OVH application secret"
  type        = string
  sensitive   = true
}

variable "OVH_CONSUMER_KEY" {
  description = "OVH consumer key"
  type        = string
  sensitive   = true
}
