
provider "google" {
  project = "your-gcp-project-id"
  region  = "northamerica-northeast1"
}

resource "google_storage_bucket" "automation_reports" {
  name          = "platform-automation-reports"
  location      = "NORTHAMERICA-NORTHEAST1"
  force_destroy = true
}
