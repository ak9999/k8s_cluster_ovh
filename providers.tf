terraform {
  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = "= 2.12.0"
    }
  }
}
# Configure the OVH Provider
# Credentials should be set via environment variables:
#   export OVH_ENDPOINT="ovh-us" (or "ovh-eu")
#   export OVH_APPLICATION_KEY="your-app-key"
#   export OVH_APPLICATION_SECRET="your-app-secret"
#   export OVH_CONSUMER_KEY="your-consumer-key"
#
# To get credentials:
# 1. Log into OVH control panel
# 2. Go to API section
# 3. Create a new application
# 4. Authorize the application for VPS management

provider "ovh" {
  endpoint           = var.ovh_endpoint
  application_key    = var.OVH_APPLICATION_KEY
  application_secret = var.OVH_APPLICATION_SECRET
  consumer_key       = var.OVH_CONSUMER_KEY
}
