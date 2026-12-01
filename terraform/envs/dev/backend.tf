terraform {
  backend "gcs" {
    bucket = "sarah-alotaibi-playground1-tfstate"
    prefix = "envs/dev"
  }
}