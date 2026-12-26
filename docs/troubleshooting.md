# Troubleshooting

## Run the doctor

Run the panel's health checks as root:

```sh
sudo bukapanel doctor
```

The doctor prints one line per check and exits non-zero while any check fails. Fix the first failed check, then run it again.

## Collect a diagnostics bundle

Write the doctor report, panel status and recent failed tasks to a bundle:

```sh
sudo bukapanel doctor --bundle /tmp/bukapanel-bundle.tar.gz
```

The bundle is a tar.gz archive. Review it before sharing it with a bug report. Secrets in the bundle are redacted, but it can contain site names and server details.

Attach the reviewed archive to an issue on the project's issue tracker.

## Check the services

The panel runs as systemd services and a helper socket. Check their state:

```sh
systemctl status bukapanel bukapanel-worker bukapanel-helper.socket
```

If a service is stopped, start it with `sudo systemctl start <unit>`. After an update that did not finish, check that the panel and worker services are active and the helper socket is listening.

## Read the logs

Read the panel, worker and helper logs:

```sh
journalctl -u bukapanel -u bukapanel-worker -u bukapanel-helper
```

Add `-f` to follow logs while you reproduce a problem, or `-b` for the current boot. Site logs and task logs are also on each site's Logs tab and on the Tasks page. If the panel cannot start, read the logs from the console and run `sudo bukapanel doctor` again after fixing the cause.

## Known limits

- If a PHP version includes a custom or PECL extension package outside BukaPanel's PHP repository, BukaPanel keeps no rollback copy for that version and cannot restore it automatically after an update, so back up the server before updating PHP.

See [Not in version 0.1](./not-in-v0.1.md) for features that are not part of this release.
