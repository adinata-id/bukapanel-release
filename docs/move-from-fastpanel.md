# Moving from FASTPANEL

BukaPanel has no FASTPANEL importer in version 0.1, so the move is manual. See [Not in version 0.1](./not-in-v0.1.md).

## Before you start

Keep the old server running while you copy the site. Lower the domain's DNS TTL a day before the switch to shorten downtime.

Install BukaPanel on the new server ([Installing BukaPanel](./install.md)). Install the PHP branch and the database engine the site uses from Software or during setup.

Create the site in BukaPanel with the same domain and PHP branch. Add a database on the site's Databases tab with the same engine.

## Copy the files

On FASTPANEL, create an archive of the site's files as tar.gz or zip. On BukaPanel, open the new site's Files tab, upload the archive into `htdocs` and extract it with the target folder empty.

The Files extractor accepts archives with at most 10,000 entries and 1 GiB of uncompressed content. For a larger site, use Sites > Import, which accepts zip or tar.gz archives up to 1 GiB compressed and 64 GiB extracted and keeps at most 64 MiB of entry paths and link targets in memory (each entry counts 64 bytes plus its path and link target, about 500,000 entries with 60-character paths); if the site is larger than that, copy the files over SFTP into the site's `htdocs`. Check that file permissions let the site user read the files.

## Import the database

Export an SQL dump from FASTPANEL with the database's own export tool. On the new site's Databases tab, create the database and import the SQL file. Choose Empty the database first only when replacing existing data.

If the dump comes from a different engine, adapt it to the engine you chose in BukaPanel before importing. Update the site's configuration file, such as `wp-config.php` or `.env`, with the new database name, user and password shown once by BukaPanel.

## Recreate custom nginx directives

FASTPANEL nginx directives are not copied. Open the new site's Advanced tab and add the directives the site needs under Custom nginx directives. The panel stores the text as written and includes it in the site's generated nginx configuration on every render.

Port `.htaccess` rules to nginx directives when the site relied on Apache. Check rewrite rules, redirects, headers and PHP settings. Test the configuration with `sudo bukapanel doctor` after adding directives.

## Switch DNS

After the files, database and nginx directives work on the new server, switch the domain's A and AAAA records to the new server's IP address. Keep the old server running until DNS has propagated and the site has been tested on the new server.

Request a certificate in BukaPanel after DNS points at the new server. For a proxied Cloudflare domain, use DNS validation or install a Cloudflare Origin certificate; see [SSL and Cloudflare](./ssl-cloudflare.md).

## Verify the move

Run `sudo bukapanel doctor` on the new server and fix every failed check. Open the site over HTTPS, sign in to its admin area, submit a form and check that uploads, permalinks, cron jobs and outgoing mail work.

Recreate any cron jobs and scheduled tasks from FASTPANEL on the site's Cron tab. Check that a backup target is configured if the site should be backed up; see [Backups](./backups.md).

If something fails, collect a diagnostics bundle as described in [Troubleshooting](./troubleshooting.md).
