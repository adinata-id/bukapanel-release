# Changelog

BukaPanel is currently in pre-release alpha. Release notes for each version are published on the [GitHub Releases page](https://github.com/adinata-id/bukapanel-release/releases).

## 0.1.0-alpha.7

- Docker Engine and the Compose plugin, installed from Docker's apt repository.
- Docker stacks with Compose YAML and encrypted environment values; published ports bind to loopback by default with an option to publish on all interfaces.
- Container start, stop, restart, remove and live logs, plus image, volume and network management and a previewed prune that removes only chosen anonymous volumes.
- Public-port warnings on the Docker page, and Expose with a domain and certificate for containers.
- `bukapanel rebuild` and `bukapanel doctor` cover Docker stacks.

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

- One-command installer for Debian 12/13 and Ubuntu 24.04/26.04 on amd64 and arm64, verifying release signatures and checksums against embedded public keys.
- Panel served over HTTPS on port 8443 with a self-signed certificate, host-header checks, and SQLite in WAL mode with full sync.
- Admin account with forced first-login password change, TOTP two-factor authentication, sessions, and an audit log.
- Dashboard with system status, tasks with live log output, `status` and `doctor` diagnostics (including `doctor --bundle`), database snapshots, and scheduled update checks.
- Signed panel updates from `bukapanel update` and the Updates page, with a database snapshot before migrating and automatic rollback on failure.
- systemd units with memory limits (150 MB high, 200 MB max per panel process) and a socket-activated root helper.

Sites, Docker, WordPress, file manager, backups, and the remaining v0.1 features ship in later pre-releases.
