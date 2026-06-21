provider "google" {
  project     = "qwiklabs-gcp-04-c13f328eae6e"
  region      = "us-west1"
  zone        = "us-west1-a"
}


module "compute_instances" {
  source = "./modules/instances"
}

module "storage" {
  source = "./modules/storage"
}

module "vpc" {
    source  = "terraform-google-modules/network/google"
    version = "10.0.0"

    project_id   = var.project_id
    network_name = "tf-vpc-750734"
    routing_mode = "GLOBAL"

    subnets = [
        {
            subnet_name           = "subnet-01"
            subnet_ip             = "10.10.10.0/24"
            subnet_region         = var.region
        },
        {
            subnet_name           = "subnet-02"
            subnet_ip             = "10.10.20.0/24"
            subnet_region         = var.region
        }
    ]
}

resource "google_compute_firewall" "tf_firewall" {
  name    = "tf-firewall"
  network = module.vpc.network_name

direction     = "INGRESS"
source_ranges = ["0.0.0.0/0"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_tags = ["web"]
}

terraform {
  backend "gcs" {
    bucket  = "tf-bucket-616745"
    prefix  = "terraform/state"
  }
}
