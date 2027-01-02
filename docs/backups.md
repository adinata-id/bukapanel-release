# Backups

## Backup targets

Open Backups to manage backup targets. A target is local disk or S3-compatible storage.

A local target must use `/var/lib/bukapanel/backups` or a folder inside it. The built-in local target uses that path. An S3-compatible target needs an endpoint, region, bucket, optional prefix, access key and secret key.

Add an optional passphrase to a target to encrypt its backup archives. The passphrase is stored encrypted and is required to restore the archive. Turn on Allow site owners to use this target to show the target on site Backups tabs.

Choose an automatic target on the Backups page. WordPress updates and other automatic backups use it. If no automatic target is configured, those operations refuse to run until you add one or choose the built-in target.

## Schedules and retention

Open a site's Backups tab to run a manual backup or create a schedule. A schedule backs up the site to a chosen target daily or weekly at a set time.

Retention keeps the newest 1 to 100 successful backups for the schedule; the default is 7. Older backups beyond retention are pruned, and failed backups older than 30 days are pruned. Site owners can back up only to targets marked for site owners.

## Restore

On the same server, choose Restore on a backup in the site's Backups tab. Restore replaces the site's files, databases, cron jobs, web server setting and custom directives with the backup's contents.

To restore onto another server, configure the same backup target on that server. If the backed-up site uses OpenLiteSpeed or Apache, install that web server on the destination server first. On the Backups page, choose Restore a backup as a new site, pick the target and archive, and enter a new domain. A new domain is required when restoring as a new site. The restore creates the site and its Linux user from the archive.

If the original site is on the same server, its database names are already taken. The panel then gives the copy's databases and database users new names. The database passwords stay the same.

- **WordPress and Laravel** copies start automatically. The panel writes the new names into `wp-config.php` or `.env` first, so the copy never uses the original site's database.
- **Other applications** stay suspended, because the panel cannot be sure where they keep their database settings. The task log shows the database and user names to use. Change them in the site's Files tab, then resume the site.

WordPress or Laravel copies also stay suspended when their configuration is unusual, for example when `wp-config.php` loads another file, when another file still names the original database, or when the site uses a database that is not in the backup. The task log says what to check.

A suspended copy does not run: visitors see an error page, and PHP, cron jobs and SFTP are off. The Files tab still works.

A files-only copy stays suspended when the original database is on the same server, because the files still point to it. Give the copy its own database, change the settings in the Files tab, then resume the site.

A WordPress copy keeps the address stored in the backup, so it redirects to the original domain until you change `siteurl` and `home` to the new domain.

The panel detects an encrypted archive from the file itself. A target passphrase is required to restore an encrypted archive; a plain archive restores even when the target has a passphrase.

## Panel state backup and restore

A panel state backup contains the panel database and environment file, including `APP_KEY`. On the Backups page, enter a passphrase of at least 8 characters and choose one or more targets. The archive is encrypted with the passphrase, which the panel never stores.

To restore on a new server running the same BukaPanel version, copy the archive to the server. Run:

```sh
sudo bukapanel state:restore /root/bukapanel-state.tar.gz
```

Enter the passphrase when prompted, then run:

```sh
sudo bukapanel rebuild
```

The restore replaces the panel database and keeps `APP_KEY` from the backup. The rebuild recreates nginx, PHP, cron and site configuration from the database. The panel stops and restarts its services during the restore.

## Encryption key warning

`APP_KEY` in `/etc/bukapanel/bukapanel.env` encrypts stored secrets such as Cloudflare tokens, S3 keys, backup target passphrases, the mail relay password and certificate private keys.

If `APP_KEY` is lost, those secrets cannot be read, even from a database backup. Keep the panel state backup and its passphrase safe; anyone with both can read the panel's secrets. The panel never stores the state backup passphrase.
