variable "project_name" {
  type    = string
  default = "tire-manager"
}

variable "image_repository" {
  description = "Repository in existing DigitalOcean Container Registry"
  type        = string
  default     = "image-name"
}

variable "image_tag" {
  description = "Tag of the already pushed production image"
  type        = string
}

variable "uploads_bucket" {
  description = "Worldwide unique name for the upload bucket"
  type        = string
}

variable "app_secret" {
  type      = string
  sensitive = true
}

variable "mercure_jwt_secret" {
  type      = string
  sensitive = true
}

variable "spaces_runtime_access_key" {
  type      = string
  sensitive = true
}

variable "spaces_runtime_secret_key" {
  type      = string
  sensitive = true
}
