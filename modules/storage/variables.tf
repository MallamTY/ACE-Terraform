variable "project_id" {
  type        = string
  default      = "qwiklabs-gcp-04-c13f328eae6e"
  description = "The GCP Project ID where resources will be managed"
}

variable "region" {
  type        = string
  default     = "us-west1"
  description = "The target region for the cloud infrastructure"
}

variable "zone" {
  type        = string
  default     = "us-west1-a"
  description = "The target availability zone"
}