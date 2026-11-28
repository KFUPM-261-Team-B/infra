terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }

    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = "kfupm-261-team-b"
  region  = "us-central1"
}

provider "google-beta" {
  project = "kfupm-261-team-b"
  region  = "us-central1"
}
