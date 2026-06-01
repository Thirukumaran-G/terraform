# VPC
resource "google_compute_network" "vpc" {
  name = var.vpc-name
  auto_create_subnetworks = false
}

# Subnet
resource "google_compute_subnetwork" "subnet" {
  name = var.vpc-name
  network = google_compute_network.vpc.id
  ip_cidr_range = var.subnet_cidr
  region = var.region
}

# firewall 1
resource "google_compute_firewall" "allow-internal" {
  name = "${var.vpc-name}-allow-internal"
  network = google_compute_network.vpc.id
  allow {
    protocol = "tcp"
  }
  allow {
    protocol = "udp"
  }
  allow {
    protocol =  "icmp"
  }
  source_ranges = "10.0.0.0/8"

}

# firewall 2
resource "google_compute_firewall" "allow-http" {
  name = "${var.vpc-name}-allow-http"
  network = google_compute_network.vpc.id
  allow {
    protocol = "tcp"
    ports = ["443", "80"]
  }
  target_tags = "http-server"
  source_ranges = "0.0.0.0/0"
}

# firewall3
resource "google_compute_firewall" "allow-health-check" {
  name = "${var.vpc-name}-allow-health-check"
  network = google_compute_network.vpc.id
  allow {
    protocol = "tcp"
    ports = ["80"]
  }
  source_ranges = ["130.211.0.0/22", "35.191.0.0/16"]
  target_tags = "http-server"
}





