output "lo_ip" {
  value = google_compute_address.ip.ip_address
}

output "lb_name" {
  value = google_compute_forwarding_rule.frontend.name
}