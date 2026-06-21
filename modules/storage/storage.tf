resource "google_storage_bucket" "tf_bucket_616745" {
  name          = "tf-bucket-616745"
  location      = "US"
  force_destroy = true

  uniform_bucket_level_access = true
}