# File manager

## File operations

Open a site's Files tab to browse its `htdocs` folder. The file manager lists files and folders with their sizes and permissions.

You can create files and folders, upload files, download files, rename, move, copy, delete, change permissions and download a folder as a zip archive. File operations run as the site's Linux user and stay inside the site's tree.

Uploads of up to 500 MB use resumable chunks. An unfinished upload can be cancelled from the uploads list.

## Archives

Use Compress to create a zip or tar.gz archive of a file or folder. Use Extract on a zip or tar.gz archive to unpack it into a target folder under `htdocs`; leave the target empty to extract into `htdocs`.

Extraction refuses entries that would write outside the target folder, such as `..` paths or absolute paths. An archive extracted inside the target folder never writes outside `htdocs`. Extraction accepts archives with at most 10,000 entries and 1 GiB of uncompressed content. For a larger site, use Sites > Import, which accepts zip or tar.gz archives up to 1 GiB compressed and 64 GiB extracted. Import keeps at most 64 MiB of entry paths and link targets in memory (each entry counts 64 bytes plus its path and link target, about 500,000 entries with 60-character paths). If the site is larger than that, copy the files over SFTP into `htdocs`.

## Editing files

The Edit action opens UTF-8 text files up to 512 KB in the browser editor. The editor checks the file version when saving, so a file changed since it was opened is not overwritten.

Binary files and files larger than 512 KB cannot be edited in the panel. Download them or use SFTP instead.

## Disk limits

When the site owner is over the package disk limit, the panel refuses uploads and says the disk limit is reached. The check runs when an upload starts and before each chunk is accepted.

Free space by deleting files, or ask an admin to raise the limit. SFTP uploads are not blocked by the panel's disk limit; see [Users and packages](./users-and-packages.md).
