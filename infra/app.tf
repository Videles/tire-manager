resource "digitalocean_app" "web" {
  spec {
    name   = var.project_name
    region = "ams"

    database {
      name       = "pg-db"
      engine     = "PG"
      version    = "17"
      production = false
    }

    env {
      key   = "APP_ENV"
      value = "prod"
    }

    env {
      key   = "APP_DEBUG"
      value = "0"
    }

    env {
      key   = "APP_SECRET"
      value = var.app_secret
      type  = "SECRET"
    }

    env {
      key   = "DATABASE_URL"
      value = "$${pg-db.DATABASE_URL}"
      type  = "SECRET"
    }

    env {
      key   = "REDIS_URL"
      value = digitalocean_database_cluster.valkey.uri
      type  = "SECRET"
    }

    env {
      key   = "SPACES_ENDPOINT"
      value = "https://ams3.digitaloceanspaces.com"
    }

    env {
      key   = "SPACES_BUCKET"
      value = digitalocean_spaces_bucket.uploads.name
    }

    env {
      key   = "SPACES_KEY"
      value = var.spaces_runtime_access_key
      type  = "SECRET"
    }

    env {
      key   = "SPACES_SECRET"
      value = var.spaces_runtime_secret_key
      type  = "SECRET"
    }

    service {
      name               = "web"
      instance_count     = 1
      instance_size_slug = "apps-s-1vcpu-0.5gb"
      http_port          = 80

      image {
        registry_type = "DOCR"
        repository    = var.image_repository
        tag           = var.image_tag
      }

      env {
        key   = "SERVER_NAME"
        value = ":80"
      }

      env {
        key   = "MERCURE_PUBLISHER_JWT_KEY"
        value = var.mercure_jwt_secret
        type  = "SECRET"
      }

      env {
        key   = "MERCURE_SUBSCRIBER_JWT_KEY"
        value = var.mercure_jwt_secret
        type  = "SECRET"
      }

      health_check {
        http_path = "/healthcheck"
      }
    }

    job {
      name               = "migrations"
      kind               = "PRE_DEPLOY"
      instance_count     = 1
      instance_size_slug = "apps-s-1vcpu-0.5gb"

      image {
        registry_type = "DOCR"
        repository    = var.image_repository
        tag           = var.image_tag
      }

      run_command = "php bin/console doctrine:migrations:migrate --no-interaction --allow-no-migration"
    }

    ingress {
      rule {
        match {
          path {
            prefix = "/"
          }
        }

        component {
          name = "web"
        }
      }
    }
  }

  lifecycle {
    precondition {
      condition     = startswith(digitalocean_database_cluster.valkey.uri, "rediss://")
      error_message = "The Valkey connection must use TLS via rediss://."
    }
  }
}
