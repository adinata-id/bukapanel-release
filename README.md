# BukaPanel

BukaPanel is a lightweight VPS control panel for Debian and Ubuntu servers. BukaPanel v0.1.3 is released. See the [Documentation](docs/index.md) for install and feature guides.

## Documentation

User documentation is in [docs/index.md](docs/index.md). It covers installing BukaPanel, creating the first site, multi-web server (Nginx, OpenLiteSpeed and Apache), SSL and Cloudflare, databases, backups, moving from FASTPANEL, users and packages, the file manager, Docker, WordPress, updating and troubleshooting.

## Install

On a fresh, supported server, run:

```sh
curl -fsSL https://raw.githubusercontent.com/adinata-id/bukapanel-release/main/install.sh -o install.sh && sudo bash install.sh
```

Supported systems: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64.

See [Installing BukaPanel](docs/install.md) for how interactive and unattended installs work, the license terms and first login.

Installer options:

- `--email <address>`: admin account email address
- `--admin-user <name>`: admin account name (default: `admin`)
- `--hostname <name>`: public hostname for the panel (defaults to the server's hostname)
- `--port <port>`: HTTPS port for the panel (default: `8443`)
- `--channel <stable|alpha>`: release channel (default: `stable`)
- `--version <version>`: install a specific version
- `--php <versions|none>`: PHP branches to install, as a comma-separated list (defaults to the recommended branch; `none` skips PHP)
- `--web <servers>`: web servers to install: `nginx` (default), `multi`, or comma-separated names such as `nginx,openlitespeed` or `nginx,apache`
- `--db mariadb|mysql|postgresql|none`: database engine to install (default: `mariadb`; `none` skips it)
- `--no-swap`: do not create a swap file on a server with less than 1 GB of memory
- `--force`: continue when a web server, PHP, a database server or another control panel is already installed (ports 80 and 443 must still be free)
- `--yes`: accept the license terms and continue without prompts (required for every unattended install)
- `--help`: show the installer help and exit

For an unattended install, for example:

```sh
sudo bash install.sh --email admin@example.com --hostname panel.example.com --yes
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

See [Updating the panel](docs/updating.md) for automatic updates, snapshots and rollback.

## Reporting a bug

Please report bugs through the [issue tracker](https://github.com/adinata-id/bukapanel-release/issues) using the bug report template.

Before opening an issue, collect a diagnostics bundle:

```sh
sudo bukapanel doctor --bundle /tmp/bukapanel-bundle.tar.gz
```

Review the bundle before attaching it to the issue. Secrets in the bundle are redacted, but check that it contains no personal information you do not want to share.

See [Troubleshooting](docs/troubleshooting.md) for more help.

## Source code

BukaPanel's source code is not public. BukaPanel is closed source, free to use, and requires no license key or activation.
