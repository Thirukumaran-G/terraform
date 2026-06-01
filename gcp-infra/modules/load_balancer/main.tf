resource "google_compute_address" "ip" {
  name = "${var.name}-ip"
  region = var.region
  network_tier = "STANDARD"
}

resource "google_compute_region_health_check" "health" {
  name = "${var.name}-health"
  region = var.region

  http_health_check {
    port = 80
    request_path = "/health"
  }
}

resource "google_compute_region_backend_service" "backend" {
  name = "${var.name}-backend"
  region = var.region
  protocol = "HTTP"
  load_balancing_scheme = "EXTERNAL"
  health_checks = [google_compute_region_health_check.health.id]

  backend {
    group = var.mig_id
    balancing_mode = "UTILIZATION"
    capacity_scaler = 1.0
  }
}

resource "google_compute_region_url_map" "urlmap" {
  name = "${var.name}-urlmap"
  region = var.region
  default_service = google_compute_region_backend_service.backend.id
}

resource "google_compute_region_target_http_proxy" "proxy" {
  name = "${var.name}-proxy"
  region = var.region
  url_map = google_compute_region_url_map.urlmap.map_id
}

resource "google_compute_forwarding_rule" "frontend" {
  name = "${var.name}-frontend"
  region = var.region
  ip_address = google_compute_address.ip
  ip_protocol = "TCP"
  port_range = "80"
  target = google_compute_region_target_http_proxy.proxy
  load_balancing_scheme = "EXTERBAL"
  network_tier = "STANDARD"
}
