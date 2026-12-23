# Changelog

BukaPanel is currently in pre-release alpha. Release notes for each version are published on the [GitHub Releases page](https://github.com/adinata-id/bukapanel-release/releases).

## 0.1.0-alpha.5

- Users and packages: admin pages to manage panel accounts and shared limit packages for sites, databases, cron jobs, backups and disk space. Creating a user shows its generated password once; users can create their own PHP and static sites within their package limits.
- Soft disk usage: the helper measures each site's files as its own Linux user and adds database sizes, showing over-limit warnings on the dashboard and site pages plus a `Disk limit exceeded` notification for admins. Creating sites, databases, cron jobs and backups is refused over a limit, while deleting existing sites and backups still works.
- Site collaborators and ownership transfer: an owner can add collaborators by exact email to manage a site without deleting it or changing access. Admins can move a site to another owner, removing the previous owner's keys and prompting for an SFTP password change when one is set.
- PHP settings: users can change only the allow-listed PHP settings; admin-only values are preserved when a user edits a site.
- Required two-factor authentication for everyone: an admin with confirmed two-factor can require every account to set it up, while the admin stays signed in and setup, logout and password change routes remain reachable.
- Settings > Audit log page with events showing who, what, when, subject and IP, filters for actor, action and inclusive UTC dates, and newest-first pages.
- Scoped dashboard, task and list views so non-admin users see only their own or assigned sites, backups, certificates, notifications and tasks.
- Route-walking permission table test: every registered route is checked against the documented role permissions.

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

- One-command installer for Debian 12/13 and Ubuntu 24.04/26.04 on amd64 and arm64, verifying release signatures and checksums against embedded public keys.
- Panel served over HTTPS on port 8443 with a self-signed certificate, host-header checks, and SQLite in WAL mode with full sync.
- Admin account with forced first-login password change, TOTP two-factor authentication, sessions, and an audit log.
- Dashboard with system status, tasks with live log output, `status` and `doctor` diagnostics (including `doctor --bundle`), database snapshots, and scheduled update checks.
- Signed panel updates from `bukapanel update` and the Updates page, with a database snapshot before migrating and automatic rollback on failure.
- systemd units with memory limits (150 MB high, 200 MB max per panel process) and a socket-activated root helper.

Sites, Docker, WordPress, file manager, backups, and the remaining v0.1 features ship in later pre-releases.
