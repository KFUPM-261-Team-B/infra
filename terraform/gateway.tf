resource "google_api_gateway_api" "team_b_api" {
  provider = google-beta
  project  = "kfupm-261-team-b"
  api_id   = "team-b-api"

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_api_gateway_api_config" "team_b_config" {
  provider      = google-beta
  project       = "kfupm-261-team-b"
  api           = google_api_gateway_api.team_b_api.api_id
  api_config_id = "team-b-config-v2"

  openapi_documents {
    document {
      path     = "openapi.yaml"
      contents = filebase64("${path.module}/../openapi.yaml")
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_api_gateway_gateway" "team_b_gateway" {
  provider   = google-beta
  project    = "kfupm-261-team-b"
  region     = "us-central1"
  gateway_id = "team-b-gateway"
  api_config = google_api_gateway_api_config.team_b_config.id

  lifecycle {
    prevent_destroy = true
  }
}
