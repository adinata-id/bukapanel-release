# Changelog

BukaPanel v0.1.3 is released. Release notes for each version are published on the [GitHub Releases page](https://github.com/adinata-id/bukapanel-release/releases).

## 0.1.3

BukaPanel 0.1.3 is a stable release that replaces 0.1.2 and includes all 0.1.3-rc.1 changes.

- Multi-web server support: run Nginx alone (default) or add optional **OpenLiteSpeed** (`127.0.0.1:8188/8190` with Sury `php<branch>-litespeed` LSAPI, built-in LSCache and `.htaccess` support; WebAdmin disabled) and **Apache** (`127.0.0.1:8288/8290` with `mpm_event`, PHP-FPM and `AllowOverride All`; no `mod_php`) behind the Nginx edge on ports 80 and 443. The BukaPanel interface remains served over HTTPS on port 8443.
- Installer and live upgrade: choose Nginx only or multi-web server during interactive setup or with `--web nginx|multi|nginx,openlitespeed|nginx,apache`. Existing Nginx-only servers can enable multi-web server from **Software → Enable multi-web server** (or `bukapanel software:install openlitespeed` / `apache`) with zero downtime and zero edits to existing Nginx site configs.
- Per-site web server selection and directives: pick or switch between Nginx, OpenLiteSpeed and Apache per PHP or static site on create, import and **Domains & SSL** (reverse proxy sites stay on Nginx); manage per-engine custom directives on **Advanced** with dual validation and atomic rollback; trigger **Reload OpenLiteSpeed** after `.htaccess` edits.
- Backups, diagnostics and rebuild: backups record the site's web server and custom directives and refuse cross-server restore cleanly when the required web server is not installed on the target server; `bukapanel doctor` checks web backends and site configs; `bukapanel rebuild` regenerates Nginx, OpenLiteSpeed and Apache configs together.
- Hardening from live VPS QA (Ubuntu 24.04, Ubuntu 26.04 and Debian 12): updated OpenLiteSpeed APT signing key (`lst_repo.gpg`) with stale key/source refresh, explicit `lshttpd.service` systemd unit installation with `daemon-reload`, `CGIRLimit` and per-site access logs in OpenLiteSpeed config, private-tmp swap directory setup for `openlitespeed -t`, LSAPI worker refresh on PHP INI/extension updates, and post-start ownership restoration for zero-drift `bukapanel doctor`.

Tested before release: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64; fresh installs; updates from 0.1.2; and live multi-web server QA on Ubuntu 24.04 and Ubuntu 26.04.

## 0.1.3-rc.1

This candidate replaces 0.1.2 and adds multi-web server support (Nginx edge with optional OpenLiteSpeed and Apache), installer `--web` selection, zero-downtime live enablement, per-site web server selection and custom directives with atomic rollback, and QA hardening.

- Multi-web server support: run Nginx alone (default) or add optional **OpenLiteSpeed** (`127.0.0.1:8188/8190` with Sury `php<branch>-litespeed` LSAPI, built-in LSCache and `.htaccess` support; WebAdmin disabled) and **Apache** (`127.0.0.1:8288/8290` with `mpm_event`, PHP-FPM and `AllowOverride All`; no `mod_php`) behind the Nginx edge on ports 80 and 443. The BukaPanel interface remains served over HTTPS on port 8443.
- Installer and live upgrade: choose Nginx only or multi-web server during interactive setup or with `--web nginx|multi|nginx,openlitespeed|nginx,apache`. Existing Nginx-only servers can enable multi-web server from **Software → Enable multi-web server** (or `bukapanel software:install openlitespeed` / `apache`) with zero downtime and zero edits to existing Nginx site configs.
- Per-site web server selection and directives: pick or switch between Nginx, OpenLiteSpeed and Apache per PHP or static site on create, import and **Domains & SSL** (reverse proxy sites stay on Nginx); manage per-engine custom directives on **Advanced** with dual validation and atomic rollback; trigger **Reload OpenLiteSpeed** after `.htaccess` edits.
- Backups, diagnostics and rebuild: backups record the site's web server and custom directives and refuse cross-server restore cleanly when the required web server is not installed on the target server; `bukapanel doctor` checks web backends and site configs; `bukapanel rebuild` regenerates Nginx, OpenLiteSpeed and Apache configs together.
- Hardening from live VPS QA (Ubuntu 24.04, Ubuntu 26.04 and Debian 12): updated OpenLiteSpeed APT signing key (`lst_repo.gpg`) with stale key/source refresh, explicit `lshttpd.service` systemd unit installation with `daemon-reload`, `CGIRLimit` and per-site access logs in OpenLiteSpeed config, private-tmp swap directory setup for `openlitespeed -t`, LSAPI worker refresh on PHP INI/extension updates, and post-start ownership restoration for zero-drift `bukapanel doctor`.

## 0.1.2

BukaPanel 0.1.2 is a stable release that replaces 0.1.1 and includes all 0.1.2-rc.1 through 0.1.2-rc.7 changes.

- Upgrade: after updating, `doctor --update-gate` discovers missing default PHP extensions with a 15-second local check and queues one background `php.extension.install` task per PHP branch in `bukapanel-worker`, instead of running `apt-get` synchronously inside the 60-second update gate. This prevents multi-PHP and slow-mirror rollbacks when upgrading from 0.1.1. `bukapanel doctor` reports pending default installs while those tasks are queued or running, and still fails when a task fails or an uncovered extension is missing.
- PHP software stack: default PHP extensions are installed with PHP branches, batch extension installs use one shared task subject, and the software catalog runs without extra daemon processes.
- Panel domain and SSL: set the panel domain directly from **Settings → SSL** with dynamic `TrustHosts` (no restart), while IP access remains available as a fallback. **Force DNS** verifies two manual TXT records (`_bukapanel-verify.<domain>` and `_acme-challenge.<domain>`) per record before certificate issuance, prefers reachable IPv4 name servers and queries selected servers concurrently, and works with Cloudflare Proxy ON.
- Mail relay and backups: **Test SMTP** checks connection, TLS and authentication without saving or changing Postfix. **Test settings** on backup target forms and rows verifies Local disk and S3-compatible storage without saving a target.
- WordPress and auth UX: the **Add WordPress** CTA opens the New site form with the WordPress preset and **Install WordPress now** selected. The `PasswordInput` component adds show/hide controls to Login and every password field.
- UI, layout and fallback: collapsed sidebar symmetry (70 px) with a top-bar expand control; consistent `p-5` card padding and 20 px table edge alignment across all 54 pages; table row actions use `size="sm"`; `HelperUnavailable` explains when the helper service is unreachable.
- UI polish: metrics, dates, IPs, sizes and counts use monospace tabular numerals; table action gaps and button sizing are consistent; removed one-sided accent bars, uppercase micro-labels and trailing navigation arrows; select chevrons use design-system tokens; inline links and controls have a shared `outline-accent` focus-visible fallback.
- Databases and Docker: show one-time database and database-user credentials after creating or importing from the global and site database pages (reading Inertia's separate `flash` prop); display Docker stack service port mappings from the service port fields (`public_port` → `private_port`) instead of `undefined`.
- Installer: `install.sh` cleans up its `/tmp/.bukapanel-install.*` download directory on exit after a successful install, with a regression test.

Tested before release: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64; fresh installs; updates from 0.1.1; and a live multi-PHP upgrade with background default PHP extension backfill.

## 0.1.2-rc.7

This candidate replaces 0.1.2-rc.6 and moves the post-update default PHP extension backfill off the synchronous update-gate timeout path.

- Upgrade: `doctor --update-gate` now discovers missing default PHP extensions with a 15-second local check and queues one background `php.extension.install` task per PHP branch in `bukapanel-worker` instead of running `apt-get` synchronously inside the 60-second update gate, preventing multi-PHP or slow-mirror rollbacks when upgrading from 0.1.1.
- Diagnostics: `bukapanel doctor` reports `PHP extensions: ok (installing defaults in background ...)` while those queued/running tasks cover all missing extensions, and still fails if a task fails or an uncovered extension is missing.

## 0.1.2-rc.6

This candidate replaces 0.1.2-rc.5 and fixes public installer temporary directory cleanup found on the Ubuntu 26.04 fresh install.

- Installer: the EXIT cleanup trap now sees the temporary directory, so `install.sh` removes its `/tmp/.bukapanel-install.*` download directory after a successful install instead of leaving it behind.
- Adds an installer regression test for temp directory cleanup; includes all 0.1.2-rc.4 fixes and the rc.5 release-bar exemption.

## 0.1.2-rc.5

This candidate replaces 0.1.2-rc.4 and includes no binary changes.

- Release bar: register the doctor CLI stderr warning (`commands/doctor.go`) as a non-config exemption so the `render-goldens` gate passes for the rc.3 update-gate backfill warning.
- Includes all 0.1.2-rc.4 fixes: database credential flash cards, Docker service port display, bounded Force DNS TXT verification, and the keyboard focus ring fallback.

## 0.1.2-rc.4

This candidate replaces 0.1.2-rc.3 and fixes issues found during the fresh-install QA run.

- Databases: show one-time database and database-user credentials after creating or importing from the global and site database pages; the panel now reads Inertia's separate `flash` prop.
- Docker: display stack service port mappings from the service port fields (`public_port` → `private_port`) so running stacks show addresses instead of `undefined`.
- Panel SSL: make Force DNS TXT verification return within the request timeout by preferring reachable IPv4 name servers and querying selected servers concurrently.
- Keyboard focus: add a shared `outline-accent` focus-visible fallback for inline links and controls that do not define their own focus ring.

## 0.1.2-rc.3

This candidate replaces 0.1.2-rc.2 and completes the upgrade path from 0.1.1.

- Upgrade: `doctor --update-gate` now installs the missing default PHP extensions on installed PHP branches after the panel switches to the new release, so `bukapanel doctor` exits 0 after upgrading from 0.1.1.
- Includes all 0.1.2-rc.2 features: panel domain and SSL management with Force DNS, mail and backup connection tests, WordPress and password UX, and the UI layout, spacing, and typography pass.

## 0.1.2-rc.2

This candidate replaces 0.1.2-rc.1 and adds an upgrade backfill for the default PHP extension stack.

- Upgrade: after updating, BukaPanel installs the missing default PHP extensions on installed PHP branches, so `bukapanel doctor` exits 0 after upgrading from 0.1.1.
- Panel domain and SSL: set the panel domain directly from **Settings → SSL** with dynamic `TrustHosts` (no restart), while IP access stays active as a fallback. **Force DNS** uses two manual TXT records (`_bukapanel-verify.<domain>` and `_acme-challenge.<domain>`) with per-record verification before certificate issuance and works with Cloudflare Proxy ON.
- Mail relay and backups: **Test SMTP** in the relay settings form checks connection, TLS, and authentication without saving or changing Postfix. **Test settings** on backup target forms and table rows verifies Local disk and S3-compatible storage without saving a target.
- WordPress and auth UX: the **Add WordPress** CTA opens the New site form with the WordPress preset and **Install WordPress now** selected. The `PasswordInput` component adds show/hide controls to Login and every password field.
- UI, layout, and fallback: collapsed sidebar symmetry (70px) with a top-bar expand control; consistent `p-5` card padding and 20px table edge alignment across all 54 pages; table row actions use `size="sm"`; `HelperUnavailable` explains when the helper service is unreachable.
- UI polish: metrics, dates, IPs, sizes, and counts use monospace tabular numerals; table action gaps and button sizing are consistent; removed one-sided accent bars, uppercase micro-labels, and trailing navigation arrow glyphs; select chevrons use design-system tokens.

## 0.1.2-rc.1

This candidate replaces 0.1.1 and adds panel domain and SSL management, connection tests for mail and backups, WordPress and password UX improvements, and a full UI spacing and typography pass.

- Panel domain and SSL: set the panel domain directly from **Settings → SSL** with dynamic `TrustHosts` (no restart), while IP access stays active as a fallback. **Force DNS** uses two manual TXT records (`_bukapanel-verify.<domain>` and `_acme-challenge.<domain>`) with per-record verification before certificate issuance and works with Cloudflare Proxy ON.
- Mail relay and backups: **Test SMTP** in the relay settings form checks connection, TLS, and authentication without saving or changing Postfix. **Test settings** on backup target forms and table rows verifies Local disk and S3-compatible storage without saving a target.
- WordPress and auth UX: the **Add WordPress** CTA opens the New site form with the WordPress preset and **Install WordPress now** selected. The `PasswordInput` component adds show/hide controls to Login and every password field.
- UI, layout, and fallback: collapsed sidebar symmetry (70px) with a top-bar expand control; consistent `p-5` card padding and 20px table edge alignment across all 54 pages; table row actions use `size="sm"`; `HelperUnavailable` explains when the helper service is unreachable.
- UI polish: metrics, dates, IPs, sizes, and counts use monospace tabular numerals; table action gaps and button sizing are consistent; removed one-sided accent bars, uppercase micro-labels, and trailing navigation arrow glyphs; select chevrons use design-system tokens.

## 0.1.1

This patch release fixes installer, security and reliability issues found after 0.1.0 and includes the `go.laravel.com` v0.7.0 update.

- Installer: `apt-get` now waits up to 5 minutes for the dpkg lock and runs non-interactively, and is skipped when its packages are already present, so installs no longer fail while `unattended-upgrades` holds the lock.
- Installer: setup rolls back a failed install instead of leaving a half-installed panel behind, and retries explain how to clean up an interrupted install.
- Installer: an executable temporary directory is used when `/tmp` is mounted `noexec`, downloads have timeouts and retries, and the channel manifest version is read safely from single-line JSON.
- Setup: `--port 80` and `--port 443` are refused because nginx uses those ports, `--port 65535` explains that phpMyAdmin uses the next port, and `--help` lists `--admin-user` and `--no-swap`.
- Panel: the panel and phpMyAdmin listeners accept IPv6 connections, phpMyAdmin sign-on and expired-session redirects keep the accessed host and IPv6 brackets, and expired sessions return to the accessed host instead of `APP_URL`.
- Panel: a failure to bind or serve the HTTPS listeners stops the service so systemd restarts it, `X-Bukapanel-PMA-Origin` is stripped from panel requests, the internal proxy accepts only `X-Forwarded-For` and `X-Forwarded-Proto`, and cleaned `/__pma` paths are denied.
- Software: the PHP keyring is installed through `apt-get` so it waits for the dpkg lock, phpMyAdmin archives install across filesystems without deleting the previous copy first, and firewall and phpMyAdmin installs refresh package lists first.
- Certificates and tasks: blocked certificate renewals only run inside the 30-day renewal window and back off, and reaping an interrupted task restores stuck site and certificate states.
- Backups: S3 targets use automatic bucket lookup so modern AWS S3 and virtual-hosted-only endpoints work.
- Two-factor authentication: page history is encrypted on two-factor pages, TOTP codes and recovery codes cannot be reused concurrently, and file manager requests read the current `XSRF-TOKEN` cookie.
- Panel UI: update progress polls without reloading while the panel is still running, the audit filter form and toggle switches stay in sync after server responses, and the top navigation has a menu on narrow screens.
- Upgrade note: users signed in on 0.1.0 are signed out once after updating to 0.1.1 because the `go.laravel.com` v0.7.0 session fingerprint changed; signing in again continues normally.

Tested before release: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64; updates from 0.1.0 and earlier releases; and a fresh install with the dpkg lock held and `/tmp` mounted `noexec`.

## 0.1.1-rc.1

This candidate replaces 0.1.0. All checks that ran on 0.1.0 are repeated on this version. It fixes installer, security and reliability issues found after 0.1.0 and includes the `go.laravel.com` v0.7.0 update.

- Installer: `apt-get` now waits up to 5 minutes for the dpkg lock and runs non-interactively, and is skipped when its packages are already present, so installs no longer fail while `unattended-upgrades` holds the lock.
- Installer: setup rolls back a failed install instead of leaving a half-installed panel behind, and retries explain how to clean up an interrupted install.
- Installer: an executable temporary directory is used when `/tmp` is mounted `noexec`, downloads have timeouts and retries, and the channel manifest version is read safely from single-line JSON.
- Setup: `--port 80` and `--port 443` are refused because nginx uses those ports, `--port 65535` explains that phpMyAdmin uses the next port, and `--help` lists `--admin-user` and `--no-swap`.
- Panel: the panel and phpMyAdmin listeners accept IPv6 connections, phpMyAdmin sign-on and expired-session redirects keep the accessed host and IPv6 brackets, and expired sessions return to the accessed host instead of `APP_URL`.
- Panel: a failure to bind or serve the HTTPS listeners stops the service so systemd restarts it, `X-Bukapanel-PMA-Origin` is stripped from panel requests, the internal proxy accepts only `X-Forwarded-For` and `X-Forwarded-Proto`, and cleaned `/__pma` paths are denied.
- Software: the PHP keyring is installed through `apt-get` so it waits for the dpkg lock, phpMyAdmin archives install across filesystems without deleting the previous copy first, and firewall and phpMyAdmin installs refresh package lists first.
- Certificates and tasks: blocked certificate renewals only run inside the 30-day renewal window and back off, and reaping an interrupted task restores stuck site and certificate states.
- Backups: S3 targets use automatic bucket lookup so modern AWS S3 and virtual-hosted-only endpoints work.
- Two-factor authentication: page history is encrypted on two-factor pages, TOTP codes and recovery codes cannot be reused concurrently, and file manager requests read the current `XSRF-TOKEN` cookie.
- Panel UI: update progress polls without reloading while the panel is still running, the audit filter form and toggle switches stay in sync after server responses, and the top navigation has a menu on narrow screens.

## 0.1.0

BukaPanel 0.1.0 is the first stable release. It runs on Debian 12 and 13 and Ubuntu 24.04 and 26.04 on amd64 (x86_64) servers only; arm64 is not supported in this release.

- Installer and updates: one-command install with signature and checksum verification, the license terms shown and accepted during install, an optional swap file on small servers, `bukapanel update` with a database snapshot and automatic rollback, automatic panel updates off by default, and `status`, `doctor`, `doctor --bundle`, `rebuild` and `state:backup`/`state:restore`.
- Panel and accounts: HTTPS panel with a forced first-login password change, TOTP two-factor authentication that an admin can require for every account, sessions, audit log, admin and user accounts, shared limit packages, site collaborators and ownership transfer.
- Sites and PHP: static, PHP and reverse proxy sites, nginx with custom directives, PHP branches and extensions, per-version and per-site PHP settings and updates, cron jobs, SFTP, site logs, and certificates with HTTP or Cloudflare DNS validation, import and renewal reminders.
- Databases: MariaDB, MySQL and PostgreSQL databases and users with grants, export and import, and one-click phpMyAdmin sign-on limited to the site's databases.
- Backups and migration: manual or scheduled backups to local disk or S3-compatible storage, optional encryption, restore on the same server or as a new site, import of a site archive and SQL dump including WordPress `wp-config.php` rewriting, and panel state backup and restore.
- File manager: per-site files and folder sizes, chunked uploads with resume up to 500 MB, downloads and folder archives, a text editor with conflict checks, permissions, and archive create and extract.
- Security and mail: firewall rules that confirm or revert automatically, fail2ban jails with banned addresses, unban and allow-list, and a mail relay with a test message that carries panel notifications by email.
- Dashboard, software and notifications: CPU, memory, swap, disk and load, service states, panel and PHP updates, expiring certificates, recent tasks and live task logs, in-panel and email notifications, and a software catalog for nginx, PHP, database engines, phpMyAdmin, Redis, Memcached, fail2ban, ImageMagick, Git, Composer and WP-CLI.
- Docker: Docker Engine and Compose stacks with encrypted environment values, published ports on loopback by default, container start, stop, restart, remove and logs, image, volume and network management and prune, and Expose with a domain and certificate.
- WordPress: one-step install, inventory refresh, one-click wp-admin login, core, plugin and theme updates with automatic backup and maintenance mode, plugin and theme management, and nginx rules for WordPress sites.

Idle memory: 28 MB for the two panel processes with 20 sites.

The 24-hour memory soak on a 1 GB server passed with `PASS soak samples=284 retained=278 max_kib=71528 slope_kib_per_24h=-240` (peak RSS 71,528 KiB against the 153,600 KiB limit; no upward trend).

Tested before release: Debian 12, Debian 13, Ubuntu 24.04 and Ubuntu 26.04 on amd64; updates from every earlier release (0.1.0-alpha.1 through 0.1.0-rc.6), including forced update failures and signing key rotation; and the 24-hour memory soak.

## 0.1.0-rc.6

This candidate replaces 0.1.0-rc.5. All checks that ran on rc.5 are repeated on this version.

- Command line: `bukapanel phpmyadmin:sweep --force` scans for orphan temporary database accounts immediately; the scheduled sweep still runs the scan at most every 15 minutes.

## 0.1.0-rc.5

This candidate replaces 0.1.0-rc.4. All checks that ran on rc.4 are repeated on this version.

- Performance: the phpMyAdmin session sweep checks for temporary database accounts at most every 15 minutes, so the privileged helper exits after a minute of inactivity and frees its memory on small servers.
- Testing: the memory soak tool waits for nginx to reload a new site and removes its test upload from any working directory.

## 0.1.0-rc.4

This candidate replaces 0.1.0-rc.3. All checks that ran on rc.3 are repeated on this version.

- Software: PHP and MariaDB now install on a fresh Ubuntu cloud server whose package lists start empty. BukaPanel refreshes the package lists before installing software.

## 0.1.0-rc.3

This candidate replaces 0.1.0-rc.2. All checks that ran on rc.2 are repeated on this version.

- Systems: BukaPanel 0.1.0 is offered for amd64 (x86_64) servers only. arm64 support is deferred and no arm64 download is published; arm64 servers are reported as unsupported during install.
- Databases: Revoke access on a site's Databases page now asks for confirmation and names the database user and database before removing access.
- Restores: invalid database or user rename targets and invalid foreign database names are refused before the backup upload is accepted.
- Command line: the docs for `bukapanel db:restore` now list the `--state-restore` option.

## 0.1.0-rc.2

This candidate replaces 0.1.0-rc.1. It adds no new features. All checks that ran on rc.1 are repeated on this version.

- Restores: a copy restored beside the original site can no longer run against the original site's database. WordPress and Laravel copies get their new database names and start automatically; other applications stay suspended until you check their database settings.
- Restores: an encrypted backup is recognised from the file itself, so old backups still restore after you add or remove the passphrase on a target.
- Backups: a site that is too large to restore is now refused when the backup is made, not when you need it back.
- Backups: a schedule made by a user stops writing to a target after an admin closes that target to users.
- Databases: one database user can now have access to several databases. Choose Revoke access on a database's user list to remove one access, and Open phpMyAdmin on the Databases page to sign in from any database row.
- PHP: several PHP changes within a few seconds no longer stop PHP for every site on that version.
- Rebuild: `bukapanel rebuild` also restores PHP settings and the panel certificate, and it continues with the other parts when one fails. `bukapanel doctor` now checks both.
- Doctor: the diagnostics bundle hides more passwords, tokens and addresses, and it lists the system and software versions.
- WordPress: failed settings changes now show the reason and a Try again button. Core file verification no longer trusts files inside the site. Refresh stays fast on servers with many installs.
- WordPress: an update that is interrupted no longer reopens a half-updated site by itself.
- WordPress: pretty permalinks now work for a WordPress install in a subfolder. The web server settings are updated when the WordPress inventory finds or loses that install.
- Import: reverse proxy sites no longer show the Import page, because they have no files to import.
- Installer: clearer messages when a download fails, and an installed FASTPANEL is detected.
- Audit log: certificate checks, firewall setup and restores from the command line are now recorded.

## 0.1.0-rc.1

This is the v0.1.0 release candidate and includes all v0.1.0 capabilities:

- Installer and updates: one-command install on Debian 12 and 13 and Ubuntu 24.04 and 26.04 on amd64 with signature and checksum verification, the license terms shown and accepted during install, an optional swap file on small servers, `bukapanel update` with a database snapshot and automatic rollback, automatic panel updates off by default, and `status`, `doctor`, `doctor --bundle`, `rebuild` and `state:backup`/`state:restore`.
- Panel and accounts: HTTPS panel with a forced first-login password change, TOTP two-factor authentication that an admin can require for every account, sessions, audit log, admin and user accounts, shared limit packages, site collaborators and ownership transfer.
- Sites and PHP: static, PHP and reverse proxy sites, nginx with custom directives, PHP branches and extensions, per-version and per-site PHP settings and updates, cron jobs, SFTP, site logs, and certificates with HTTP or Cloudflare DNS validation, import and renewal reminders.
- Databases: MariaDB, MySQL and PostgreSQL databases and users with grants, export and import, and one-click phpMyAdmin sign-on limited to the site's databases.
- Backups and migration: manual or scheduled backups to local disk or S3-compatible storage, optional encryption, restore on the same server or as a new site, import of a site archive and SQL dump including WordPress `wp-config.php` rewriting, and panel state backup and restore.
- File manager: per-site files and folder sizes, chunked uploads with resume up to 500 MB, downloads and folder archives, a text editor with conflict checks, permissions, and archive create and extract.
- Security and mail: firewall rules that confirm or revert automatically, fail2ban jails with banned addresses, unban and allow-list, and a mail relay with a test message that carries panel notifications by email.
- Dashboard, software and notifications: CPU, memory, swap, disk and load, service states, panel and PHP updates, expiring certificates, recent tasks and live task logs, in-panel and email notifications, and a software catalog for nginx, PHP, database engines, phpMyAdmin, Redis, Memcached, fail2ban, ImageMagick, Git, Composer and WP-CLI.
- Docker: Docker Engine and Compose stacks with encrypted environment values, published ports on loopback by default, container start, stop, restart, remove and logs, image, volume and network management and prune, and Expose with a domain and certificate.
- WordPress: one-step install, inventory refresh, one-click wp-admin login, core, plugin and theme updates with automatic backup and maintenance mode, plugin and theme management, and nginx rules for WordPress sites.
- Planned testing before the final 0.1.0 release: all four supported systems (Debian 12 and 13, Ubuntu 24.04 and 26.04) on amd64, an update from every earlier release including forced update failures and key rotation, and a 24-hour memory soak.

## 0.1.0-beta.1

- WordPress toolkit: one-step install on a PHP site with the WordPress preset, with the admin password shown once, plus inventory and scheduled refresh.
- One-click wp-admin login through a single-use token that expires after one minute and is refused after use.
- Core, plugin and theme updates through the panel with an automatic backup and maintenance mode; a failed update restores maintenance mode to its prior state.
- Plugins and themes pages with install by slug, activate, deactivate, update and delete.
- Maintenance mode, debug logging, auto-update and system cron toggles, core checksum verification, and `bukapanel doctor` drift reporting.
- WordPress nginx preset rules for subdirectory installs and hidden files, with wp-login.php rate limiting and xmlrpc.php refusal.
- PHP: the zip extension is installed with each PHP branch so WP-CLI can extract WordPress and extension archives.
- Verification run in a fresh Debian 12 container (2 GB memory limit) installed from the alpha channel: the public installer reported BukaPanel 0.1.0-beta.1, nginx 1.30.9, PHP 8.5 and MariaDB 10.11.19; WordPress 7.2 installed on a PHP site with the WordPress preset, the admin password was shown once and refused a second time, the revealed password logged in to wp-admin, and one-click login accepted a fresh token once and refused reuse, guesses and stale tokens. Importing a real WordPress 7.2 archive with its SQL dump rewrote `DB_NAME`, `DB_USER`, `DB_PASSWORD` and `DB_HOST` in `wp-config.php` as the site user; installing and activating `classic-widgets` and updating a plugin by slug both worked with an automatic backup and maintenance mode off; updates without an automatic target and at the package backup and disk limits were refused with the form messages and started no task; the WordPress page, navigation entry and site tab appeared as expected.
- Verification memory: after ten idle minutes `systemctl show -p MemoryCurrent` reported 14,446,592 bytes for `bukapanel` and 156,450,816 bytes for `bukapanel-worker` (170,897,408 bytes combined). The worker cgroup held about 141 MB of reclaimable file cache from the automatic backup, above the 150 MB combined expectation.
- Issues found in the beta.1 run: importing a WordPress site did not refresh the WordPress inventory, so the site's WordPress tab stayed empty until Refresh was clicked, after which it listed the install with its pending plugin update. `Update all` created the automatic backup and updated WordPress core and Akismet, then failed at the theme step with `theme update: Error: No themes updated.` and left maintenance mode off.

## 0.1.0-alpha.8

- Updates: the post-update health gate now checks only the database, helper and data directory, so site template changes wait for the re-render task instead of rolling back a release; site drift is only reported once the sites were rendered by the running release.
- Updates: a rollback now checks that the old panel answers again and records `rollback_failed` when it does not.
- Tasks: long backup, restore and import tasks may run for up to six hours, and queued tasks abandoned by a killed process are reaped instead of blocking every later update.
- Restores: every dump in the archive is checked before any database change. PostgreSQL keeps the old database until the import succeeds; MariaDB and MySQL keep a safety copy. Limits are now 64 GiB and 2,000,000 entries per archive and 8 GiB per dump, with two-hour dump and import timeouts.
- Restores: restoring as a new site beside the original now renames databases and users that already exist instead of refusing. Absolute symlinks that point inside the site are stored relative, and the restore dialog describes what it overwrites.
- Site imports keep running when the browser tab is closed.
- Security: per-site log directories are readable only by the site's own user, and phpMyAdmin logs moved to a root-only directory.
- Software: uninstalling PostgreSQL, MySQL, MariaDB or ImageMagick removes the real server packages, not only the metapackage; an engine that still holds databases is refused, and PostgreSQL status, logs and service actions use the cluster unit.
- PHP: per-version base settings now apply to every site of that version, with per-site overrides on top; nginx upload size and FastCGI timeout follow the site's settings.
- PHP updates now require a rollback copy before apt runs and roll back a failed apt transaction; automatic updates skip versions without a rollback copy.
- Certificates: expiry reminders cover every active certificate, and a Cloudflare certificate whose provider was deleted records the failure and notifies instead of expiring silently.
- Docker: `Up` waits for services and fails when one exits; ports that are only exposed are no longer labelled Public.
- Setup: the admin password is printed even when the database engine fails to install, the firewall warning points to Security, and preflight detects PHP CLI installs and other control panels.
- UI: the site overview shows SSL expiry, the available PHP update and the last backup; failed tasks show a plain-language next step; saving or deleting a firewall rule reminds you to apply it.
- CI: Docker machine tests run in their own privileged container so the main machine test keeps running under the systemd sandbox; `VMTEST_ONLY=docker` runs them alone.

## 0.1.0-alpha.7

- Docker Engine and the Compose plugin, installed from Docker's apt repository.
- Docker stacks with Compose YAML and encrypted environment values; published ports bind to loopback by default with an option to publish on all interfaces.
- Container start, stop, restart, remove and live logs, plus image, volume and network management and a previewed prune that removes only chosen anonymous volumes.
- Public-port warnings on the Docker page, and Expose with a domain and certificate for containers.
- `bukapanel rebuild` and `bukapanel doctor` cover Docker stacks.
- Verification run in a fresh Ubuntu 24.04 container limited to 2 GB of memory: Docker Engine 29.10.2 and Compose v5.8.1 installed from Docker's apt repository with `/etc/docker/daemon.json` owned by root, mode 644, holding json-file log rotation; the `umami` stack ran Umami and PostgreSQL with loopback-only port 3000, and Expose with domain (using the sslip.io hostname `umami.185.210.144.172.sslip.io`) served HTTPS with a valid Let's Encrypt certificate while port 3000 stayed on 127.0.0.1 and refused outside connections; `bukapanel` was not in the docker group. `bukapanel rebuild` kept the stack files and container ID, and `bukapanel doctor` exited 0 with `Docker stacks: ok`; after ten idle minutes `bukapanel` used 16,613,376 bytes and `bukapanel-worker` 12,972,032 bytes (29,585,408 bytes, about 28.2 MiB combined).
- Issues found in the alpha.7 run: the first stack `Up` started Umami before PostgreSQL finished its first initialization and Umami exited once; a second `Up` started both services cleanly. The verification image had no sshd, so setup skipped the baseline firewall and the panel reports it off. The site create task issued the certificate itself; no separate certificate task appeared.

## 0.1.0-alpha.6

- File manager: a Files tab for each site that browses `htdocs` with folder sizes and runs every operation as the site's Linux user.
- Chunked uploads up to 500 MB with progress, resume after an interrupted connection and cancellation; streamed downloads for files and zip archives for folders.
- File operations: new file and folder, rename, move, copy and delete, plus six permission modes.
- Text editor with conflict checks for stale versions and CRLF line-ending preservation.
- Zip and tar.gz archives with streaming compression, extraction confined to the target folder, rollback of partial extraction, and symlinks skipped with a task log message.
- Long-running file operations run as tasks with audit events.
- Fixed the alpha.5 Audit log page so malformed or backwards date filters show their validation messages on the From and To fields.
- Fixed the alpha.5 disk limit notification so a small over-limit site shows its usage in bytes or KB instead of rounding down to 0 MB.
- Verification run in a fresh Ubuntu 24.04 container limited to 1 GB of memory: the 500 MB upload resumed after an interrupted chunk at 209,715,200 bytes and the downloaded file matched the source SHA-256; `bukapanel` and `bukapanel-worker` together used at most 35,020,800 bytes sampled once per second during the upload, and after ten idle minutes used 19,795,968 and 12,890,112 bytes (32,686,080 bytes, about 31.2 MiB combined).
- Issues to fix before alpha.7: none found in the file manager. The verification container could not create the offered 1 GiB swap file (`swapon` is not permitted in an unprivileged Incus container) and its base image had no OpenSSH server, so the installer skipped the baseline firewall; both are container limitations.

## 0.1.0-alpha.5

- Users and packages: admin pages to manage panel accounts and shared limit packages for sites, databases, cron jobs, backups and disk space. Creating a user shows its generated password once; users can create their own PHP and static sites within their package limits.
- Soft disk usage: the helper measures each site's files as its own Linux user and adds database sizes, showing over-limit warnings on the dashboard and site pages plus a `Disk limit exceeded` notification for admins. Creating sites, databases, cron jobs and backups is refused over a limit, while deleting existing sites and backups still works.
- Site collaborators and ownership transfer: an owner can add collaborators by exact email to manage a site without deleting it or changing access. Admins can move a site to another owner, removing the previous owner's keys and prompting for an SFTP password change when one is set.
- PHP settings: users can change only the allow-listed PHP settings; admin-only values are preserved when a user edits a site.
- Required two-factor authentication for everyone: an admin with confirmed two-factor can require every account to set it up, while the admin stays signed in and setup, logout and password change routes remain reachable.
- Settings > Audit log page with events showing who, what, when, subject and IP, filters for actor, action and inclusive UTC dates, and newest-first pages.
- Scoped dashboard, task and list views so non-admin users see only their own or assigned sites, backups, certificates, notifications and tasks.
- Route-walking permission table test: every registered route is checked against the documented role permissions.
- Verification run on a fresh Ubuntu 24.04 server: `bukapanel doctor` exited 0, and after ten idle minutes `bukapanel` used 17,690,624 bytes and `bukapanel-worker` 9,981,952 bytes (27,672,576 bytes, about 26.4 MiB combined).
- Issues to fix before alpha.6: the Audit log page refuses malformed or backwards date filters on the server but does not show the field errors on the page; the disk limit notification reads "0 MB of a 0 MB limit" for a small over-limit site.

## 0.1.0-alpha.4

- Firewall rules under Security. New rules revert after 60 seconds unless you confirm them, and rules that would block your own connection to the panel are refused.
- fail2ban jails for SSH and the panel login, with a list of banned addresses, unban and an allow-list.
- Mail relay settings with a test message. PHP `mail()` and panel notifications are sent through the relay.
- Notifications in the panel and by email, for example when a task fails.
- Dashboard with CPU, memory, swap, disk and load, service states, pending panel, PHP and security updates, certificates close to expiry, last backups and recent tasks.
- Automatic panel updates, off by default.
- Software catalog: Redis, Memcached, fail2ban, ImageMagick, Git, Composer and WP-CLI.

## 0.1.0-alpha.3

- Software catalog with database engines: MariaDB, MySQL and PostgreSQL, plus phpMyAdmin.
- Databases for sites: create databases and users, set passwords and grants, and export and import SQL. For MariaDB and MySQL, phpMyAdmin opens with one click on its own port (8444 by default) and shows only that site's databases.
- Backup targets on local disk or S3-compatible storage. Backup archives are versioned and can be encrypted with a passphrase.
- Site backups by hand or on a schedule with retention, restore on the same server or on another one, and a final backup when a site is deleted. Backups without a site can be deleted from the Backups page.
- Site import from a zip or tar.gz archive plus an SQL dump, including rewriting `wp-config.php` for WordPress.
- Panel state backup and restore with `bukapanel state:backup` and `bukapanel state:restore`.
- Installer: `--db` chooses the database engine, and a server with less than 1 GB of memory is offered a 1 GiB swap file (`--no-swap` skips it).
- The two panel processes together used about 17 MB of memory at idle in the machine tests.

## 0.1.0-alpha.2

- Software page for nginx and PHP, sites of three types, custom nginx directives, logs, cron, SFTP, certificates, PHP status and updates, and `rebuild`.

## 0.1.0-alpha.1

First public pre-release. This build lays the panel foundation:

- One-command installer for Debian 12/13 and Ubuntu 24.04/26.04 on amd64, verifying release signatures and checksums against embedded public keys.
- Panel served over HTTPS on port 8443 with a self-signed certificate, host-header checks, and SQLite in WAL mode with full sync.
- Admin account with forced first-login password change, TOTP two-factor authentication, sessions, and an audit log.
- Dashboard with system status, tasks with live log output, `status` and `doctor` diagnostics (including `doctor --bundle`), database snapshots, and scheduled update checks.
- Signed panel updates from `bukapanel update` and the Updates page, with a database snapshot before migrating and automatic rollback on failure.
- systemd units with memory limits (150 MB high, 200 MB max per panel process) and a socket-activated root helper.

Sites, Docker, WordPress, file manager, backups, and the remaining v0.1 features ship in later pre-releases.
