terraform {
  backend "gcs" {
    bucket = "kfupm-261-team-b-tfstate"
    prefix = "terraform/state"
  }
}
