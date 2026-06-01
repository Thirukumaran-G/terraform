locals {
  app_content = file("${path.module}/app/index.html")
  nginx_conf = file("${path.module}/config/nginx.conf")
  strtup_script = file("${path.module}/startup/init.sh")
}

# vpc
module "vpc" {
  source = "./modules/vpc"
  vpc-name = var.vpc_name
  region = var.region
  subnet_cidr = var.subnet_cidr
}

# instance template
module "instance_template" {
    source = "./modules/instance-template"
    name = "${var.environment}-template"
    machine_type = var.machine_type
    image = var.vm_image
    disk_size_gb = var.disk_size_gb
    subnet_id = module.vpc.subnet_id
    region = var.region
    strtup_script = local.strtup_script
    app_content = local.app_content
    nginx_conf = local.app_content
}

# MIG
module "mig" {
  source = "./modules/mig"
  name = "${var.environment}-mig"
  region = var.region
  template_id = module.instance_template.template_id
  min_size = var.mig_min_size
  max_size = var.mig_max_size
}


# Load Balancer 
module "load_balancer" {
  source = "./modules/load_balancer"
  name = "${var.environment}-lb"
  region = var.region
  mig_id = module.mig.instance_group
  vpc_id = module.vpc.vpc_id
}