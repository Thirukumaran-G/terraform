variable "project_id" {
  description = "The Skill Boost Project Id"
  type = string
}

variable "region" {
  description = "GCP Region"
  type = string
  default = "us-central1"
}

variable "zone" {
  description = "GCP Zone"
  type = string
  default = "us-central1-a"
}

variable "environment" {
  description = "Development Environment"
  type = string
  default = "dev"
}

variable "vpc_name" {
  type = string
  default = "vpc1"
}

variable "subnet_cidr" {
  type = string
  default = "10.0.0.0/24"
}

variable "machine_type" {
  type = string
  default = "e2-medium"
}

variable "vm_image" {
  type = string
  default = "debian-cloud/debian-12"
}

variable "disk_size_gb" {
  type = number
  default = 20
}

variable "mig_min_size" {
  type = number
  default = 2
}

variable "mig_max_size" {
  type = number
  default = 4
}
