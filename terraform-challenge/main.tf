terraform {
    required_providers {
        google = {
            source = "hashicorp/google"
        }
    }
}

provider "google" {
    project = var.project_id
    region = var.region
    zone = var.zone
}

module "instances" {
    source = "./modules/instances"

    project_id = var.project_id
    region = var.region
    zone = var.zone

}

module "storage" {
    source = "./modules/storage"

    project_id = var.project_id
    region = var.region
    zone = var.zone

}

module "network" {
  source  = "terraform-google-modules/network/google"
  version = "10.0.0"

  project_id   = var.project_id
  network_name = "tf-vpc-089095"
  routing_mode = "GLOBAL"

  subnets = [
    {
      subnet_name           = "subnet-01"
      subnet_ip             = "10.10.10.0/24"
      subnet_region         = "us-west1"
    },
    {
      subnet_name           = "subnet-02"
      subnet_ip             = "10.10.20.0/24"
      subnet_region         = "us-west1"
    }
  ]
}

resource "google_compute_firewall" "tf-firewall" {
  name    = "tf-firewall"
  network = "tf-vpc-089095"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  direction     = "INGRESS"
  source_ranges = ["0.0.0.0/0"]

  # Optional but recommended for logging
  log_config {
    metadata = "INCLUDE_ALL_METADATA"
  }
}



terraform {
  backend "gcs" {
    bucket  = "tf-bucket-399119"
    prefix  = "terraform/state"
  }
}