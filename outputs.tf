output "vm_external_ip" {
  description = "Public IP of the instance"
  value       = google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip
}

output "site_url" {
  description = "URL to access the web server"
  value       = "http://${google_compute_instance.vm_instance.network_interface[0].access_config[0].nat_ip}:${var.web_port}"
}
