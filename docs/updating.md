# Updating the panel

## Check for updates

BukaPanel checks for new releases on a schedule and shows a Panel update available notice on the dashboard and in notifications when one exists. The Settings > Updates page shows the current version, latest version and the last update's result.

Open Settings > Updates and choose Check now to check immediately. On the command line run:

```sh
sudo bukapanel update --check
```

## Apply an update

Open Settings > Updates and choose Update now, then confirm Start update. The panel confirms that sites keep running while the panel restarts, stops its services, installs the release and starts again; the page waits for the panel to come back.

Or start the update from the command line:

```sh
sudo bukapanel update
```

An update does not start while tasks are queued or running. The page asks you to wait for them to finish, and the command reports it. Updates keep the panel database and `APP_KEY`; an update never resets them.

## Automatic updates

Settings > Updates has an Automatic panel updates switch. It is off by default. When it is on, the scheduled update check starts the update when a new release exists; if tasks are running it tries again on a later check.

Automatic updates do not retry an update that failed or rolled back. Fix the error and apply the next release manually.

## Snapshots and rollback

After stopping the panel and before installing a release, the updater takes a database snapshot with `db:snapshot` under `/var/lib/bukapanel/snapshots/`. If a step fails after the snapshot, the updater rolls back to the previous release, restores the database from the snapshot and restarts the old version.

The last update card shows whether the update succeeded, failed, rolled back or could not roll back, with its step, timestamps and error. Recovery completes if the server reboots during an update.

## What changes on the server

The updater swaps the release under `/usr/local/lib/bukapanel/releases/`, updates the `current` symlink and systemd units, runs migrations and health checks. A database snapshot is kept before each update.

After an update the panel writes every site's configuration again from the database so new renderers take effect without touching custom directives. If a site's configuration was changed outside the panel, `sudo bukapanel doctor` reports the drift; run `sudo bukapanel rebuild` to write configuration again from the database.
