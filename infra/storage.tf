resource "digitalocean_spaces_bucket" "uploads" {
  name   = var.uploads_bucket
  region = "ams3"
}
