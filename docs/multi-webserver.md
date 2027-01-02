# Multi-web server

BukaPanel supports running Nginx alone (default) or running multiple web servers side by side so each PHP or static site can use Nginx, OpenLiteSpeed or Apache.

## How it works

Nginx always remains the public edge on ports 80 and 443. It terminates TLS, serves HTTP/2, handles ACME HTTP validation, restores Cloudflare real client IPs, enforces site security rules and keeps the BukaPanel interface reachable on its HTTPS port (default 8443).

Optional web servers run only on loopback behind Nginx:

- **OpenLiteSpeed** listens on `127.0.0.1:8188` (HTTP) and `127.0.0.1:8190` (HTTPS). Its WebAdmin interface is disabled and port 7080 is not exposed.
- **Apache** listens on `127.0.0.1:8288` (HTTP) and `127.0.0.1:8290` (HTTPS).

Nginx sites continue to be served directly by Nginx with no extra proxy hop.

## Choosing a web server

- **Nginx**: default for PHP, static and reverse proxy sites. Uses the least memory and serves static assets and PHP-FPM sites directly.
- **OpenLiteSpeed**: runs PHP through LSAPI (`php<branch>-litespeed`) as the site's Linux user with LSCache enabled and `.htaccess` rewrite support. Recommended for WordPress sites that use the LiteSpeed Cache plugin.
- **Apache**: runs `mpm_event` with each site's PHP-FPM pool (`mod_php` is never installed) and full `.htaccess` (`AllowOverride All`) support for applications that rely on Apache directives.

Reverse proxy sites always stay on Nginx.

## Installing or enabling multi-web server

You can enable optional web servers during installation or later on a running Nginx-only server.

During an interactive install, choose Nginx only or multi-web server when prompted. For an unattended install, pass `--web`:

```sh
sudo bash install.sh --email admin@example.com --hostname panel.example.com --web multi --yes
```

`--web` accepts `nginx` (default), `multi` (Nginx, OpenLiteSpeed and Apache), or a comma-separated list such as `nginx,openlitespeed` or `nginx,apache`.

On an existing Nginx-only server, open **Software** and choose **Enable multi-web server**, or install OpenLiteSpeed or Apache individually from the Software catalog or command line:

```sh
sudo bukapanel software:install openlitespeed
sudo bukapanel software:install apache
```

Enabling optional web servers does not modify existing Nginx site configurations or interrupt live Nginx sites.

## Switching a site and custom directives

When OpenLiteSpeed or Apache is installed, you can pick the web server when creating or importing a site, or switch an existing PHP or static site on its **Domains & SSL** tab.

Each web server keeps its own custom directives under the site's **Advanced** tab (Nginx server/main blocks, Apache vhost directives and OpenLiteSpeed vhost directives). Before reloading any service, BukaPanel validates both the backend configuration and Nginx and rolls back all files if validation fails.

After editing `.htaccess` on an OpenLiteSpeed site, click **Reload OpenLiteSpeed** on the site's **Domains & SSL** or **Advanced** tab so OpenLiteSpeed picks up the updated rules.

## Memory guidance and backups

- Nginx-only installs run comfortably on 1 GB servers. Enable OpenLiteSpeed or Apache on servers with 2 GB of memory or more.
- Site backups record the site's web server and custom directives. Before restoring an OpenLiteSpeed or Apache backup onto another server, install that web server on the destination server first.
- `sudo bukapanel doctor` verifies backend listeners, base configurations and site configurations, and `sudo bukapanel rebuild` regenerates Nginx, Apache and OpenLiteSpeed site configurations together.
