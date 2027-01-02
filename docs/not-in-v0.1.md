# Not in version 0.1

## Not in v0.1

These features and limits are not part of BukaPanel 0.1:

- A mail server and mailboxes.
- A DNS server and DNS record management.
- AI features and MCP.
- Managing several servers from one panel.
- RHEL-family systems.
- ARM64 (aarch64) servers. Version 0.1 supports amd64 (x86_64) only.
- `mod_php`. Optional Apache sites run through `mpm_event` and PHP-FPM, and OpenLiteSpeed sites run through LSAPI; see [Multi-web server](./multi-webserver.md).
- A native Node.js runtime and managed long-running services. Node apps run in Docker.
- Reseller accounts.
- Kernel disk quotas, CPU or RAM limits per user, and bandwidth accounting.
- Languages other than English.
- A FASTPANEL importer. The move is manual; see [Moving from FASTPANEL](./move-from-fastpanel.md).
- Incremental backups, and backup targets other than local and S3-compatible storage.
- WordPress staging and cloning.
- A Docker app catalog, private registry logins and a container terminal.
- Monitoring history and alert channels beyond in-panel notifications and email.
- A public REST API.
- A web terminal.
- An FTP daemon.
- Malware scanning and a WAF.
- Tuning pages for PHP and databases.
- Remote database access.
- Uninstalling the panel.

## Planned for later releases

Version 0.2 plans tuning pages for PHP-FPM pool sizing, OPcache and database quick wins such as the buffer pool, connections and slow query log; a native Node.js runtime and managed services such as Node apps and Laravel queue workers; WordPress staging, cloning and search-replace; a Redis object cache; monitoring history and alerts by email, Telegram and webhook; and a container terminal and private registries.

Version 0.3 plans a REST API with scoped tokens, an MCP server for Claude Code, Codex and other agent CLIs, a FASTPANEL importer and Git deploy with webhooks.

Version 0.4 plans one view over many BukaPanel servers, site transfer between servers and more UI languages including Indonesian.

Later releases plan DNS record management starting with Cloudflare, mail server integration, kernel quotas and resource limits, reseller accounts, the RHEL family, incremental backups and more backup targets, malware scanning, Docker app templates, a signed apt repository, a web terminal, finer per-site permissions and remote database access.

## Known limits

- If a PHP version includes a custom or PECL extension package outside BukaPanel's PHP repository, BukaPanel keeps no rollback copy for that version and cannot restore it automatically after an update, so back up the server before updating PHP.

For other known limits and fixes, see [Troubleshooting](./troubleshooting.md).
