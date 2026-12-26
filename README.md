# Symfony Docker

A [Docker](https://www.docker.com/)-based installer and runtime for the [Symfony](https://symfony.com) web framework,
with [FrankenPHP](https://frankenphp.dev) and [Caddy](https://caddyserver.com/) inside!

Coding-agents ready: ships with a [Dev Container](https://containers.dev/) and a [one-page guide](docs/agents.md)
to run [OpenCode](https://opencode.ai), [Claude Code](https://claude.ai/claude-code), or any AI coding assistant,
against a local or a remote model, with an optional network sandbox.

## Getting Started

1. If not already done, [install Docker including Docker Compose](https://docs.docker.com/compose/install/) (v2.10+)
2. Run `docker compose build --pull --no-cache` to build fresh images
3. Run `docker compose up --wait` to set up and start a fresh Symfony project
4. Open `https://localhost` in your favorite web browser and [accept the auto-generated TLS certificate](https://stackoverflow.com/a/15076602/1352334)
5. Run `docker compose down --remove-orphans` to stop the Docker containers.

## Features

- Production, development and CI ready
- Blazing-fast performance thanks to [the worker mode of FrankenPHP](https://frankenphp.dev/docs/worker/)
- [Installation of extra Docker Compose services](docs/extra-services.md) with Symfony Flex
- Automatic HTTPS (in dev and prod)
- HTTP/3 and [Early Hints](https://symfony.com/blog/new-in-symfony-6-3-early-hints) support
- Real-time messaging thanks to a built-in [Mercure hub](https://symfony.com/doc/current/mercure.html)
- [Vulcain](https://vulcain.rocks) support
- Native [XDebug](docs/xdebug.md) integration
- [Hot Reloading](https://frankenphp.dev/docs/hot-reload/)
- [Dev Container](https://containers.dev/) support
- [AI coding agents](docs/agents.md) with an optional network sandbox

## CI

Run all checks:

```bash
composer ci
```

Run individual checks:

```bash
# Dependency security
php composer audit

# Symfony configuration
php bin/console lint:yaml config --parse-tags
php bin/console lint:container

# Code style and upgrade suggestions
php vendor/bin/php-cs-fixer fix --dry-run --diff
php vendor/bin/rector process --dry-run

# Static analysis and architecture
php vendor/bin/phpstan analyse
php vendor/bin/deptrac analyse --no-progress

# Tests
php bin/phpunit

# Security scans
trivy fs --scanners vuln,misconfig,secret --severity HIGH,CRITICAL --exit-code 1 --skip-dirs vendor,var,assets/vendor .
semgrep scan --config p/php --metrics off --error --strict .
```

## CD


## Tabler.io

This project uses [Tabler.io](https://tabler.io) (`@tabler/core`) for the UI, managed via Symfony AssetMapper alongside `symfony/ux-icons` for SVG icons.

### Installation & Setup

After cloning the repository, install the PHP dependencies and download the frontend assets into `assets/vendor/`:

```bash
composer install
php bin/console importmap:install
```

*(To add or upgrade frontend packages later, use `php bin/console importmap:require <package>` or `importmap:update`).*

### Verification (Dev Only)

A temporary development route is configured under `when@dev` in `config/routes.yaml` to verify that Tabler CSS, JavaScript, and icons load properly:

* **URL:** `https://localhost/test-tabler`
* **Template:** `templates/test.html.twig`

*(Note: Production assets are automatically compiled during the Docker image build via `php bin/console asset-map:compile`).*

*(Note: In case of missing auto added icons. Manually download and store used SVG icons locally in `assets/icons/`, run `php bin/console ux:icons:lock`.)*

## Docs

1. [Options available](docs/options.md)
2. [Using Symfony Docker with an existing project](docs/existing-project.md)
3. [Support for extra services](docs/extra-services.md)
4. [Deploying in production](docs/production.md)
5. [Debugging with Xdebug](docs/xdebug.md)
6. [TLS Certificates](docs/tls.md)
7. [Using MySQL instead of PostgreSQL](docs/mysql.md)
8. [Using Alpine Linux instead of Debian](docs/alpine.md)
9. [Using a Makefile](docs/makefile.md)
10. [Updating the template](docs/updating.md)
11. [Troubleshooting](docs/troubleshooting.md)
12. [Using AI coding agents](docs/agents.md)

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
