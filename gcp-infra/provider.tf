terraform {
    required_providers {
      google = {
        source = "hasicorp/google"
        version = "-> 5.0"
      }
    }
}

provider "google" {
  project = var.project_id
  region = var.region
}

