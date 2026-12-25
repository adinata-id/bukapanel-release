# BukaPanel

BukaPanel is a lightweight VPS control panel for Debian and Ubuntu servers. It is currently in pre-release alpha: features are still being added and the interface and installation flow may change between releases.

## Features

- Sites: PHP, static and reverse proxy sites with certificates, SFTP access, cron jobs, logs and custom nginx directives.
- File manager: a Files tab for each site to browse `htdocs` with folder sizes, edit text files with conflict checks, upload up to 500 MB in resumable chunks, download files and zipped folders, change permissions, and compress or extract zip and tar.gz archives.
- Databases: MariaDB, MySQL and PostgreSQL, with users, SQL export and import.
- phpMyAdmin: one-click sign-on for MariaDB and MySQL that shows only the databases of the chosen site.
- Backups: manual and scheduled site backups to local disk or S3-compatible storage, with optional encryption.
- Restore: bring a site back on the same server or on another one, import a site from an archive and an SQL dump, and restore the panel's own state.
- Security: firewall rules that revert unless you confirm them, and fail2ban for SSH and panel logins.
- Users and packages: admin pages for user accounts and packages with limits for sites, databases, cron jobs, backups and disk space; users can create their own PHP and static sites, and admins can manage collaborators and move site ownership.
- Mail and notifications: an SMTP relay for PHP `mail()` and for notifications in the panel and by email.
- Software: nginx, PHP, database engines, Redis, Memcached, ImageMagick, Git, Composer and WP-CLI.
- Docker: Docker Engine and Compose with stacks, encrypted environment values, loopback-only published ports by default, container lifecycle and logs, images, volumes, networks, previewed prune of chosen anonymous volumes, and Expose with a domain and certificate.
- WordPress: a WordPress tab on PHP sites with the WordPress preset, one-step install with the admin password shown once, inventory and scheduled refresh, one-click wp-admin login, core, plugin and theme updates with an automatic backup, plugins and themes management, maintenance/debug/auto-update/system-cron toggles, core checksum verification, and `doctor` drift reporting.

WordPress needs WP-CLI and the PHP `mysql` extension for the site's branch. Install WP-CLI from Software as the `wpcli` item (`POST /software/installs` with `{"item":"wpcli","branch":""}` or `bukapanel software:install wpcli`); it installs the phar at `/usr/local/lib/bukapanel/tools/wp-cli.phar`. Software installs the PHP `mysql` extension with one click for the site's branch (`POST /software/php/{branch}/extensions` with `{"extension":"mysql"}`).

## Install

On a fresh, supported server, run:

```sh
curl -fsSL https://raw.githubusercontent.com/adinata-id/bukapanel-release/main/install.sh -o install.sh && sudo bash install.sh --channel alpha
```

Until the first stable release the alpha channel is the one to install. Change `--channel alpha` to `stable` once a stable release is published.

Supported systems: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64 and arm64. Docker needs a server with more than 1 GB of memory; use a 2 GB server for Docker and stacks such as Umami.

The one-line install is interactive and asks for the admin email address. The installer installs nginx, PHP and a database engine, creates the admin account and prints the panel URL, email address, a generated password and the installed web server, PHP and database versions once.

Installer options:

- `--email <address>`: admin account email address
- `--admin-user <name>`: admin account name (default: `admin`)
- `--hostname <name>`: public hostname for the panel (defaults to the server's hostname)
- `--port <port>`: HTTPS port for the panel (default: `8443`)
- `--channel <stable|alpha>`: release channel (default: `stable`)
- `--version <version>`: install a specific version
- `--php <versions|none>`: PHP branches to install, as a comma-separated list (defaults to the recommended branch; `none` skips PHP)
- `--db <mariadb|mysql|postgresql|none>`: database engine to install (default: `mariadb`; `none` skips it)
- `--no-swap`: do not create a swap file on a server with less than 1 GB of memory
- `--force`: continue when a web server, PHP, a database server or another control panel is already installed (ports 80 and 443 must still be free)
- `--yes`: continue without confirmation prompts (required for unattended installs when warnings are present)
- `--help`: show the installer help and exit

For an unattended install, for example:

```sh
sudo bash install.sh --channel alpha --email admin@example.com --hostname panel.example.com --yes
```

## Updating

The panel checks for new releases and shows when an update is available. Review and apply it from the Updates page in the panel, or start the update from the command line:

```sh
sudo bukapanel update
```

To only check for an update without applying it:

```sh
sudo bukapanel update --check
```

## Reporting a bug

Please report bugs through the [issue tracker](https://github.com/adinata-id/bukapanel-release/issues) using the bug report template.

Before opening an issue, collect a diagnostics bundle:

```sh
sudo bukapanel doctor --bundle /tmp/bukapanel-bundle.tar.gz
```

Review the bundle before attaching it to the issue. Secrets in the bundle are redacted, but check that it contains no personal information you do not want to share.

## Source code

BukaPanel's source code is not public. BukaPanel is closed source, free to use, and requires no license key or activation.
