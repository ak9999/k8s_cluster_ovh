output "vps_name" {
  description = "Name of the VPS instance"
  value       = ovh_vps.k3s.name
}

output "vps_display_name" {
  description = "Display name of the VPS"
  value       = ovh_vps.k3s.display_name
}

output "vps_state" {
  description = "Current state of the VPS"
  value       = ovh_vps.k3s.state
}

output "vps_cluster" {
  description = "Physical cluster where the VPS is located"
  value       = ovh_vps.k3s.cluster
}

output "vps_zone" {
  description = "OpenStack region where the VPS is located"
  value       = ovh_vps.k3s.zone
}

output "vps_vcore" {
  description = "Number of vCores"
  value       = ovh_vps.k3s.vcore
}

output "vps_memory" {
  description = "Memory (RAM) in MB"
  value       = ovh_vps.k3s.model.memory
}

output "vps_disk" {
  description = "Disk capacity in GB"
  value       = ovh_vps.k3s.model.disk
}

output "vps_offer_type" {
  description = "VPS offer type"
  value       = ovh_vps.k3s.offer_type
}

output "vps_monitoring_ips" {
  description = "IP blocks for OVH monitoring"
  value       = ovh_vps.k3s.monitoring_ip_blocks
}
