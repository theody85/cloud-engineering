variable "project_id" {
    description = "The ID of the project to create the instance in."
    type        = string
    default = "qwiklabs-gcp-03-c6ec50f94834"
}

variable "region" {
    description = "The region to create the instance in."
    type        = string
    default = "us-west1"
}

variable "zone" {
    description = "The zone to create the instance in."
    type        = string
    default = "us-west1-b"
}