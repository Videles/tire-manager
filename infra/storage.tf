resource "digitalocean_spaces_bucket" "uploads" {
  name   = var.uploads_bucket
  region = "ams3"
}

import {
  to = digitalocean_spaces_bucket.uploads
  id = "ams3,tire-manager-bucket"
}
