# Creating your first site

## Open the site wizard

Sign in as an admin and open Sites, then choose New site. nginx must be installed first; install it from Software if the wizard shows the warning.

The site wizard creates a PHP site, a static site or a reverse proxy site. A PHP site runs as the site's Linux user through PHP-FPM on Nginx or Apache, or through LSAPI on OpenLiteSpeed.

## Enter the domain

Enter the domain, such as `example.com`. The wizard preselects the PHP type and the recommended PHP branch, and adds the `www` name when the domain has one dot. Optional settings such as the owner, web server, preset, PHP branch, certificate and database stay under Show options.

Choose the preset that matches the site: generic for most PHP sites, wordpress for WordPress, or laravel for Laravel. When optional web servers are installed, you can also pick Nginx, OpenLiteSpeed or Apache for PHP and static sites (see [Multi-web server](./multi-webserver.md)). A static site needs no PHP branch. A reverse proxy forwards requests to a host and port on this server and always stays on Nginx.

Submit the form. The panel creates the site's Linux user and runs the creation as a task you can follow.

## Check the document root

The default document root is the site's `htdocs` folder under `/home/<site user>/`. nginx serves the files there. A custom document root is a subfolder of `htdocs`, set on the Advanced tab after the site exists.

Upload or copy the site's files into `htdocs` on the Files tab or over SFTP. Create a database on the Databases tab if the site needs one.

## Point the domain at the server

Add a DNS A record for the domain pointing at the server's IP address, and an AAAA record if the server has IPv6. Add the `www` name too when the wizard added it.

Wait for DNS to resolve before requesting a certificate with HTTP validation. If the domain is behind Cloudflare, use DNS validation instead; see [SSL and Cloudflare](./ssl-cloudflare.md).

## Open the site

When the creation task finishes, open `https://<domain>` or choose the site from Sites. The site's page is the hub for its Domains & SSL, PHP, Databases, Files, Cron, Backups, Logs, Access, WordPress and Advanced tabs.
