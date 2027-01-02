# WordPress

## Install WordPress

WordPress runs on a PHP site. Install WP-CLI from Software and add the PHP `mysql` extension to the site's PHP branch; the WordPress tab links to both when they are missing.

Create the site with the WordPress preset, or open a PHP site's WordPress tab. Enter the site title, WordPress admin user name and admin email address, then install. The document root must be empty. The generated WordPress admin password is shown once; copy it when the panel shows it.

When OpenLiteSpeed is installed, you can choose OpenLiteSpeed for a WordPress site to run PHP over LSAPI with built-in LSCache and `.htaccess` support. See [Multi-web server](./multi-webserver.md).

## One-click login

The WordPress tab can create a one-click login link for a WordPress install. The link carries a single-use token that expires after 60 seconds.

The token signs in a WordPress administrator only. It is stored hashed, cleared when used, and never written to task payloads, audit details or logs. Generate a new link when one expires.

## Updates

The WordPress tab lists pending core, plugin and theme updates and can update core, plugins, themes or all of them. Each update takes a backup to the automatic backup target first and refuses to run when no automatic target is configured.

The panel keeps the three newest automatic backups for the site. WordPress runs in maintenance mode only while it works, and maintenance mode is turned off afterwards. A failed update does not leave the site in maintenance mode. If you turned maintenance mode on in the panel before an update, the panel keeps it on until you turn it off; a temporary maintenance file left by WordPress or a plugin is cleared.

The WordPress tab also verifies core files against the official checksums, listing changed, missing and unexpected extra files, and refreshes the inventory of installs, plugins and themes. The scheduled refresh keeps pending update counts current.

## WordPress toggles

The WordPress tab has per-install toggles:

- Maintenance mode: puts the site in maintenance mode until turned off.
- Debug mode: writes errors to the site's PHP error log instead of displaying them.
- Core updates: choose minor and major releases, minor releases only, or no core updates.
- Update plugins automatically and Update themes automatically: turn WordPress automatic updates on for plugins and themes. When only some plugins or themes update automatically, the page says so; saving the form without changing those switches leaves them as they are.
- Use system cron: runs WordPress cron events every five minutes from a site cron job instead of page visits.

## Blocked files

On a site with the WordPress preset, the generated configuration refuses PHP files under `wp-content/uploads` and blocks `xmlrpc.php` unless Allow xmlrpc.php is turned on in the site's web settings. WordPress login attempts are rate limited at the Nginx edge.

The WordPress preset also denies dotfiles. These rules are written into the generated web server configuration and reapplied by `sudo bukapanel rebuild`.

For a WordPress install in a subfolder, nginx sends requests that do not match a file to that subfolder's `index.php`, so pretty permalinks work. The panel adds and removes these rules when the WordPress inventory refresh finds or loses a subfolder install.
