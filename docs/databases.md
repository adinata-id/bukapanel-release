# Databases

## Engines

BukaPanel manages `mariadb`, `mysql` and `postgresql` databases. Install the engines the server needs from Software; the installer can also install one during setup.

Each site's Databases tab lists its databases and users. The panel creates databases and users through the helper and never runs database clients from the web process.

## Create a database and user

Open a site's Databases tab or the Databases page and create a database. Choose the engine, the database name and an optional user name. The default user name matches the database name.

The panel shows the host, database name, user name and password once. Create more users with Create a database user, then grant each user access to the databases it needs on the same tab. Choose Revoke access beside a user under Access to remove one grant. You can change a user's password or delete a user or database at any time.

## Export and import

On a database row, export downloads an SQL dump of the database. Import uploads an SQL file or imports a dump from a path inside the site, optionally emptying the database first.

Exports use the database engine's own dump tools. Imports apply the dump only to the target database and reject files that try to leave it.

## phpMyAdmin

phpMyAdmin is available for MariaDB and MySQL databases, not PostgreSQL. Choose Open phpMyAdmin on a database row on the Databases page or the site's Databases tab to sign in with one click.

The panel creates a temporary `pma_` user scoped to the database, opens phpMyAdmin on its own origin and expires the session after 10 minutes. The temporary account and its grant are removed when the session ends or the sweep command runs. The panel session is not shared with phpMyAdmin.

## Passwords

The panel stores no database passwords. Credentials are shown once when a database or user is created or a password is changed.

If a database password is lost, set a new one from the database's user list. The old password stops working immediately.
