# Users and packages

## Roles

Every panel account has the admin or user role.

Admins manage the server: Users, Packages, Software, Security, Settings, Backups, Docker and all sites. Admins ignore package limits.

Users sign in to manage their own sites and the sites where they are a collaborator. A user's package sets the resources they can create. New accounts, and accounts whose password was reset, must choose a new password at the next sign-in. Suspended users cannot sign in.

## Site collaborators

The owner of a site and admins can add a collaborator on the site's Access tab. Enter the email address of an active user account, or choose the user from the list.

A collaborator can manage the site's features, such as files, databases, cron jobs, domains and backups. Managing access and transferring ownership stay with the site owner and admins.

Admins can move a site to another owner on the Access tab. Moving the site removes the previous owner's access and deletes the SSH keys that owner added.

## Package counts

Packages set how many sites, databases, cron jobs and stored backups a user may have. Create and edit packages on the Packages page; use -1 for an unlimited count.

The panel checks the package limit when a user creates a site, database, cron job or backup, and when restoring or importing a site. When a count is at its limit, the action is refused with a message that names the limit. Lowering a package limit does not delete existing resources, but new ones are refused until the user is under the limit.

Each user has exactly one package. Admins can change a user's role and package on the Users page.

## Disk limits

A package also sets a disk limit in MB. The panel measures each site's files and database sizes with the scheduled usage collection and notifies admins when a user's usage exceeds the limit.

The disk limit is soft. The panel refuses operations that add data when the user is over the limit, such as creating a site, database or backup, uploading files, restoring or importing a site, and installing or updating WordPress. Existing files are not deleted.

SFTP uploads are not blocked by the disk limit because SFTP does not go through the panel. Usage is measured again by the scheduled collection. Free space by deleting files or databases.
