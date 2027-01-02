# Installing BukaPanel

## Requirements

BukaPanel runs on Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64.

Install on a fresh server as root with sudo. Ports 80 and 443 must be free. The installer warns when a web server, PHP, a database server or another control panel is already installed; the options list explains how to continue.

A hostname or domain for the panel that resolves to the server is recommended. The panel listens on HTTPS port 8443 by default.

Docker and multi-web server (OpenLiteSpeed or Apache alongside Nginx) work best on a server with more than 1 GB of memory. Use a 2 GB server for Docker stacks or multi-web server setups.

For the install command and its complete options list, see [the install command and its options](../README.md#install).

## Interactive install

Run the install command from [the README](../README.md#install). The installer verifies the release signature and checksums, prints the license terms from the verified release, and asks you to accept them.

On a terminal the install is interactive. It asks for the admin email address, offers the web server mode (Nginx only or multi-web server) and database engine when they were not chosen on the command line, and asks for confirmation before continuing past warnings or creating a swap file on a server with less than 1 GB of memory.

At the end it prints the panel URL, the admin email address, a generated password shown once, and the installed web server, PHP and database versions.

## Unattended install

An unattended install needs the admin email address and `--yes`. `--yes` accepts the license terms, uses the default answers for prompts, and skips confirmation on warnings.

Without a terminal, an install that has not accepted the terms with `--yes` stops before setup runs with the message that the license terms must be accepted.

Pass the email, hostname and other options from [the README list](../README.md#install). The README lists every install option, including web servers (`--web`), the database engine, PHP branches and release channel. See [Multi-web server](./multi-webserver.md) for details on Nginx, OpenLiteSpeed and Apache, and [the unattended example](../README.md#install) for a complete command.

## License terms

The installer installs its required apt packages (`ca-certificates`, `curl`, `openssl` and `tar`), downloads and verifies the release, then prints `EULA.txt` before running setup. Type `y` or `yes` at the prompt to accept the terms. Any other answer stops the install.

For unattended installs, pass `--yes` to accept the license terms. The same terms ship with every release in `EULA.txt`.

## First login

Open the panel URL printed by the installer. If the hostname does not resolve yet, open `https://<server-ip>:8443`, using the port printed by the installer.

Sign in with the admin email address and the generated password. The panel requires a new password before it opens the dashboard.

After changing the password, turn on two-step verification under Settings > Two-Factor. Admins can require two-step verification for all users on the same page.

If you lose the admin password, reset it on the server with `sudo bukapanel admin:reset-password --email <email>` and sign in with the new password.
