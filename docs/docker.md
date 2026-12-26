# Docker

Docker pages are available to admins only. Non-admin users get a 404 from Docker pages.

## Enable Docker and Compose

Install Docker from the Software page. The install adds the Docker Engine packages, the Compose plugin, the Docker apt repository and starts the Docker service.

The Docker page then shows the engine status, stacks and any port warnings. Docker needs more than 1 GB of memory; use a 2 GB server for Docker and stacks.

## Stacks

Create a stack on the Docker page with Create stack. Give it a name, paste the Compose YAML and optionally add environment variables. Environment values are stored encrypted.

The panel never rewrites the Compose file. Stack actions are up, down, restart, pull and recreate, and the stack log shows the action's output. Delete removes the stack configuration; choose Delete volumes to also delete named volumes and the stack directory.

Stack names use lowercase letters, numbers and hyphens, up to 32 characters. Compose services must publish single ports on loopback (`127.0.0.1` or `::1`) unless you turn on Publish ports on all interfaces.

## Containers, images and volumes

The Docker pages list containers, images, volumes and networks. A container row shows its state, ports and resource use, and offers start, stop, restart, remove and logs.

The Images, Volumes and Networks pages remove items that are no longer needed. The Prune page previews and removes the selected containers, images, volumes and networks; it skips images used by a container.

## Expose a container with a domain

A container that publishes a port on `127.0.0.1` can be exposed through a domain. Choose Expose on the container row, enter the domain, choose the loopback port, and optionally enable www, WebSockets and a certificate.

The panel creates a reverse proxy site that forwards the domain to the container's loopback port. The site appears under Sites and its Domains & SSL and Advanced tabs work like any other site.

## Publishing ports and firewall warnings

By default a stack publishes ports only on loopback (`127.0.0.1` or `::1`), and the panel warns when a container publishes a port on all interfaces. Turn on Publish ports on all interfaces only when the port must be reachable from outside.

Docker publishes public ports directly and the panel firewall does not filter them. For services that should be public, keep the port on loopback and expose it through a domain so nginx handles HTTPS and the firewall.

The Docker page shows warnings for public container ports and for panel ports used by containers.
