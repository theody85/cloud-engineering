resource "google_compute_instance" "tf-instance-1" {
    project = var.project_id
    zone = var.zone
    name = "tf-instance-1"
    machine_type = "e2-standard-2"

    boot_disk{
        initialize_params{
            image = "debian-cloud/debian-11"
        }
    }

    network_interface {
  network    = "tf-vpc-089095"
  subnetwork = "projects/qwiklabs-gcp-03-c6ec50f94834/regions/us-west1/subnetworks/subnet-01"
  access_config {}
}

    metadata_startup_script = <<-EOT
        #!/bin/bash
    EOT

    allow_stopping_for_update = true
}

resource "google_compute_instance" "tf-instance-2" {
    project = var.project_id
    zone = var.zone
    name = "tf-instance-2"
    machine_type = "e2-standard-2"

    boot_disk{
        initialize_params{
            image = "debian-cloud/debian-11"
        }
    }

network_interface {
  network    = "tf-vpc-089095"
  subnetwork = "projects/qwiklabs-gcp-03-c6ec50f94834/regions/us-west1/subnetworks/subnet-02"
  access_config {}
}

    metadata_startup_script = <<-EOT
        #!/bin/bash
    EOT

    allow_stopping_for_update = true
}
