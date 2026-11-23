resource "google_firestore_database" "default" {
  project     = "kfupm-261-team-b"
  name        = "(default)"
  location_id = "us-central1"
  type        = "FIRESTORE_NATIVE"

  deletion_policy = "ABANDON"
}

resource "google_storage_bucket" "genai_media" {
  project  = "kfupm-261-team-b"
  name     = "kfupm-261-team-b-genai-media"
  location = "US-CENTRAL1"

  force_destroy = false

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [encryption]
  }
}

resource "google_artifact_registry_repository" "team_b_images" {
  project       = "kfupm-261-team-b"
  location      = "us-central1"
  repository_id = "team-b-images"
  description   = "COE558 container images"
  format        = "DOCKER"

  lifecycle {
    prevent_destroy = true
  }
}
