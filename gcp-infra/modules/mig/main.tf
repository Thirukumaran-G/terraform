resource "google_compute_region_instance_group_manager" "mig" {
  name               = var.name
  region             = var.region
  base_instance_name = var.name

  version {
    instance_template = var.template_id
  }

  named_port {
    name = "http"
    port = 80
  }

  auto_healing_policies {
    health_check      = google_compute_health_check.health.id
    initial_delay_sec = 180  
  }

  depends_on = [google_compute_health_check.health]
}


resource "google_compute_health_check" "health" {
  name               = "${var.name}-health"
  check_interval_sec = 15
  timeout_sec        = 5
  healthy_threshold  = 2   
  unhealthy_threshold = 3   

  http_health_check {
    port         = 80
    request_path = "/health"  
  }

}

resource "google_compute_region_autoscaler" "autoscaler" {
  name   = "${var.name}-autoscaler"
  region = var.region
  target = google_compute_region_instance_group_manager.mig.id

  autoscaling_policy {
    min_replicas    = var.min_size
    max_replicas    = var.max_size
    cooldown_period = 90

    cpu_utilization {
      target = 0.7  
    }
  }
}