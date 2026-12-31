# Command line

## Running as root

Run BukaPanel administration commands as root with `sudo`. The `bukapanel` command lives at `/usr/local/bin/bukapanel`.

Most commands read or change root-owned files, the helper socket and systemd units, so they fail or refuse when run as another user. The root-only rule applies to every administration command.

The panel starts site operations as the site's Linux user. Do not run site file or database clients by hand as root for a site user's files.

## Status and diagnostics

Show the panel version, database path, service unit states and helper reachability:

```sh
sudo bukapanel status
```

Print the installed version:

```sh
sudo bukapanel version
```

Run the health checks:

```sh
sudo bukapanel doctor
```

The doctor prints one line per check and exits non-zero when a check fails. Use `sudo bukapanel doctor [--bundle <file>] [--update-gate]` for the complete form. `--bundle` writes a diagnostics bundle, and `--update-gate` runs only the checks the updater waits for.

```sh
sudo bukapanel doctor --bundle /tmp/bukapanel-bundle.tar.gz
```

Other diagnostics and housekeeping commands:

- `sudo bukapanel health:check` checks disk usage and enabled services.
- `sudo bukapanel tasks:busy` exits 3 while a task is queued or running.
- `sudo bukapanel tasks:reap` marks interrupted tasks as failed.

## Sites and certificates

Create a site:

`sudo bukapanel sites:create <domain> [--type <php|static|proxy>] [--preset <generic|wordpress|laravel>] [--php <branch>] [--proxy <host:port>] [--websocket] [--no-www] [--certificate]`

The command uses the first admin account as the owner. A PHP site gets the recommended branch unless `--php` is passed. A reverse proxy site needs `--proxy`.

Delete a site. Without `--yes` it prints what will be deleted and exits 2 without changing anything:

`sudo bukapanel sites:delete <domain> [--yes]`

Install a custom certificate from files, or use `-` to read one part from standard input:

`sudo bukapanel certificates:import <domain> <certificate> <key>`

Other site and certificate commands:

- `sudo bukapanel sites:rerender` writes every site's configuration again after an update.
- `sudo bukapanel certificates:tick` renews due certificates and finishes DNS validation.

## Data and backups

Restore a panel state backup:

`sudo bukapanel state:restore /root/bukapanel-state.tar.gz`

The restore prompts for the backup passphrase, puts back the panel database and the `APP_KEY` stored in the backup, and restarts the panel services. Run `sudo bukapanel rebuild` afterwards.

Back up a site to a backup target:

`sudo bukapanel backup <domain> [--target <name>]`

Without `--target` the command uses the automatic backup target.

Back up the panel database and environment file:

`sudo bukapanel state:backup [--target <name>]`

The state backup prompts for a passphrase. Without `--target` it writes to every backup target.

Other data and backup commands:

- `sudo bukapanel backups:tick` starts due backups and prunes old ones.
- `sudo bukapanel db:snapshot <path>` writes a standalone snapshot of the panel database.
- `sudo bukapanel db:restore [--state-restore] <snapshot>` restores the panel database from a snapshot (`--state-restore` is used internally by `state:restore`).
- `sudo bukapanel db:daily-snapshot` writes the daily database snapshot.
- `sudo bukapanel phpmyadmin:sweep` drops expired phpMyAdmin temporary accounts.
- `sudo bukapanel usage:collect` measures site files and database sizes for package limits.

## Updates and maintenance

Start a panel update, or only check for one:

`sudo bukapanel update [--check]`

Rebuild every site, or one site:

`sudo bukapanel rebuild [--site <domain>]`

Install a software item such as nginx, a database engine, Docker or a PHP branch:

`sudo bukapanel software:install <item> [--branch <branch>]`

`--branch` is required for PHP and refused for other items. Other maintenance commands:

- `sudo bukapanel updates:check` checks for a new panel release and starts an automatic update when enabled.
- `sudo bukapanel system:updates` refreshes the OS update counts from apt.
- `sudo bukapanel php:defaults` installs any missing default PHP extensions on the installed PHP branches.
- `sudo bukapanel php:poll` refreshes PHP updates, advisories and repository state.
- `sudo bukapanel cloudflare:refresh` refreshes the Cloudflare IP ranges.
- `sudo bukapanel wordpress:refresh` refreshes the WordPress inventory of every PHP site.
- `sudo bukapanel firewall:init` applies the baseline firewall on a fresh server.

## Administration

Create an admin account or reset an admin password:

`sudo bukapanel admin:create --email <email> --name <name>`

`sudo bukapanel admin:reset-password --email <email>`

Both print the new password once and require a password change at the next sign-in. Reset also clears the account's two-step verification.

Manage Docker stacks:

`sudo bukapanel docker:stacks:create <name> --compose <file> [--env <file|->] [--allow-public]`

`sudo bukapanel docker:stacks:action <name> <action>`

`sudo bukapanel docker:stacks:delete <name> [--volumes]`

For `docker:stacks:action`, the action is `up`, `down`, `restart`, `pull` or `recreate`. `--env` reads a JSON file of environment variables, or `-` for standard input. `--allow-public` publishes ports on all interfaces instead of loopback only.
