terraform {
  required_version = "~> 1.11.0"

  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.109"
    }
  }

  cloud {
    organization = "videles-org"

    workspaces {
      name = "tire-manager"
    }
  }
}

provider "digitalocean" {}
