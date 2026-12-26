# BukaPanel

BukaPanel is a lightweight VPS control panel for Debian and Ubuntu servers. This is the v0.1.0 release candidate. See the [Documentation](docs/index.md) for install and feature guides.

## Documentation

User documentation is in [docs/index.md](docs/index.md). It covers installing BukaPanel, creating the first site, SSL and Cloudflare, databases, backups, moving from FASTPANEL, users and packages, the file manager, Docker, WordPress, updating and troubleshooting.

## Install

On a fresh, supported server, run:

```sh
curl -fsSL https://raw.githubusercontent.com/adinata-id/bukapanel-release/main/install.sh -o install.sh && sudo bash install.sh --channel alpha
```

Until the first stable release the alpha channel is the one to install. Change `--channel alpha` to `stable` once a stable release is published.

Supported systems: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64 and arm64.

See [Installing BukaPanel](docs/install.md) for how interactive and unattended installs work, the license terms and first login.

Installer options:

- `--email <address>`: admin account email address
- `--admin-user <name>`: admin account name (default: `admin`)
- `--hostname <name>`: public hostname for the panel (defaults to the server's hostname)
- `--port <port>`: HTTPS port for the panel (default: `8443`)
- `--channel <stable|alpha>`: release channel (default: `stable`)
- `--version <version>`: install a specific version
- `--php <versions|none>`: PHP branches to install, as a comma-separated list (defaults to the recommended branch; `none` skips PHP)
- `--db mariadb|mysql|postgresql|none`: database engine to install (default: `mariadb`; `none` skips it)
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
