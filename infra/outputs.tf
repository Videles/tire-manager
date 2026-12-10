output "live_app_url" {
  value = digitalocean_app.web.live_url
}

output "app_id" {
  value = digitalocean_app.web.id
}

output "uploads_bucket" {
  value = digitalocean_spaces_bucket.uploads.name
}
