# Changelog

BukaPanel is currently in pre-release alpha. Release notes for each version are published on the [GitHub Releases page](https://github.com/adinata-id/bukapanel-release/releases).

## 0.1.0-alpha.1

First public pre-release. This build lays the panel foundation:

- One-command installer for Debian 12/13 and Ubuntu 24.04/26.04 on amd64 and arm64, verifying release signatures and checksums against embedded public keys.
- Panel served over HTTPS on port 8443 with a self-signed certificate, host-header checks, and SQLite in WAL mode with full sync.
- Admin account with forced first-login password change, TOTP two-factor authentication, sessions, and an audit log.
- Dashboard with system status, tasks with live log output, `status` and `doctor` diagnostics (including `doctor --bundle`), database snapshots, and scheduled update checks.
- Signed panel updates from `bukapanel update` and the Updates page, with a database snapshot before migrating and automatic rollback on failure.
- systemd units with memory limits (150 MB high, 200 MB max per panel process) and a socket-activated root helper.

Sites, Docker, WordPress, file manager, backups, and the remaining v0.1 features ship in later pre-releases.
