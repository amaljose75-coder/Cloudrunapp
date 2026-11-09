terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = "project-49115b32-8d11-42f9-9c1" # Replace with your real GCP Project ID
  region  = "us-central1"
}

# resource "google_storage_bucket" "my_bucket" {
#   name                     = "amaljose-first-bucket" # Must be globally unique, e.g. devops-lab-bucket-<project-id>
#   location                 = "US"
#   force_destroy            = true
#   public_access_prevention = "enforced"
#   uniform_bucket_level_access = true
# }

terraform {
  backend "gcs" {
    bucket  = "state-bucket-amaljose" 
    prefix  = "terraform/state"
  }
}