resource "google_compute_instance_template" "template" {
  name_prefix = "${var.name}-"
  machine_type = var.machine_type
  region = var.region
  disk {
    source_image = var.image
    auto_delete = true
    boot = true
    disk_size_gb = var.disk_size_gb
    disk_type = "pd-balanced"
  }

  network_interface {
    subnetwork = var.subnet_id
  }

  tags = ["http-server"]

  metadata = {
    startup-script = var.strtup_script
    app_content = var.app_content
    nginx_conf = var.nginx_conf
  }

  lifecycle {
    create_before_destroy = true
  }
}

