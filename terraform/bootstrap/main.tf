module "tfstate_bucket" {
  source     = "github.com/GoogleCloudPlatform/cloud-foundation-fabric//modules/gcs?ref=v60.0.0" 
  project_id = var.project_id
  name       = "sarah-alotaibi-playground1-tfstate"
  location   = var.region
  versioning = true
}