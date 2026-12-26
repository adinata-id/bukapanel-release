# SSL and Cloudflare

## Turn on the proxy and DNS records

In Cloudflare, add a DNS record for the domain pointing at the server's IP address and turn the proxy on. A proxied domain resolves to Cloudflare's addresses instead of the server's.

The panel detects Cloudflare's address ranges on the site. HTTP validation does not work reliably behind the proxy, so request certificates with DNS validation or install a Cloudflare Origin certificate.

Keep the proxy on when the site should hide the server's IP address and use Cloudflare's caching and protection.

## Add a Cloudflare token

In BukaPanel, open Settings > SSL and add a DNS provider. Give it a name and a Cloudflare API token with Zone: Read and DNS: Edit for the zones the site uses.

The token is stored encrypted. The panel uses it to create and remove the TXT records that prove domain ownership to Let's Encrypt. Remove a provider only when no certificate that renews with it still needs it.

## Request a certificate with DNS validation

Open the site's Domains & SSL tab and request a certificate. Choose the names, then choose Via DNS with Cloudflare and the provider you added.

The panel creates the TXT record in Cloudflare, waits for it to appear in DNS, completes validation and attaches the certificate to the site. Wildcard names work with DNS validation.

To validate by hand, choose Via DNS by hand, add the TXT record shown by the panel to your DNS provider, and click I added the record. Manual TXT records must be repeated when the certificate renews.

## Upload an Origin certificate

A Cloudflare Origin certificate can be installed instead of a Let's Encrypt certificate. In Cloudflare, create an Origin certificate for the domain and copy the certificate chain and private key.

On the site's Domains & SSL tab, install a custom certificate. Paste the PEM certificate chain, leaf first, and the unencrypted PEM private key. The key is stored encrypted and the panel serves the certificate through nginx.

## Renewal and expiry

Let's Encrypt certificates renew automatically when they are within 30 days of expiry. The panel schedules renewal and notifies you when renewal fails or when a certificate expires within 14 days.

A removed or unusable Cloudflare provider blocks automatic renewal; the panel records the failure and warns you before the certificate expires.

Custom and Origin certificates are not renewed by the panel. Replace them before the expiry date shown on the Domains & SSL tab.
