#!/usr/bin/env bash
# Installer for BukaPanel.
#
# Test hooks:
#   OS_RELEASE_FILE      Overrides the OS release file (default /etc/os-release).
#   INSTALL_ASSUME_ROOT=1 Skips the root-uid check.
#   INSTALL_TEST_RESOLVE_ONLY=1  Skips package installation, prints the resolved
#                          version and exits before downloading.
#   INSTALL_TEST_EULA_FILE  Prints this EULA file and runs the acceptance check
#                          before the root check, then exits.
#   INSTALL_TEST_EULA_YES=1  Accepts the EULA in the test hook without prompting (defaults to --yes).
#
# Environment:
#   BUKAPANEL_RELEASE_URL  Base URL for channel manifests
#                          (default https://raw.githubusercontent.com/adinata-id/bukapanel-release/main).
#   BUKAPANEL_DOWNLOAD_URL Base URL for release downloads
#                          (default https://github.com/adinata-id/bukapanel-release/releases/download).
set -euo pipefail

die() {
	echo "install.sh: $*" >&2
	exit 1
}

die_usage() {
	echo "install.sh: $*" >&2
	exit 2
}

usage() {
	cat <<'EOF'
Usage: install.sh [options] [setup options...]

Options:
  --channel <stable|alpha>  Release channel (default: stable)
  --version <version>       Install a specific version
  --php <versions|none>     PHP versions to install, comma-separated (default: recommended)
  --web <servers>           Web servers to install: nginx (default), multi, or comma-separated
                            names such as nginx,openlitespeed or nginx,apache
  --db <mariadb|mysql|postgresql|none>  Database engine to install (default: mariadb)
  --admin-user <name>       Admin account name (default: admin)
  --no-swap                 Do not create a swap file on servers with less than 1 GB of memory
  --force                   Continue when a web server, PHP, database server or another control panel is already installed
  --yes                     Accept the license terms and continue without prompts (passed to setup)
  -h, --help                Show this help and exit
  --                        Pass all remaining arguments to bukapanel setup

Any other arguments are passed to bukapanel setup, for example:
  --email admin@example.com --hostname panel.example.com --port 8443 --yes
  --db postgresql

The installer prints EULA.txt from the verified release and asks you to accept it; --yes accepts the terms for unattended installs.

Supported systems: Debian 12, Debian 13, Ubuntu 24.04, Ubuntu 26.04 (amd64).

Environment variables:
  BUKAPANEL_RELEASE_URL   Base URL for channel manifests
  BUKAPANEL_DOWNLOAD_URL  Base URL for release downloads
EOF
}

is_valid_version() {
	[[ "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z]+(\.[0-9A-Za-z]+)*)?$ ]]
}

show_eula() {
	local path="$1"
	if [ ! -f "$path" ] || [ ! -s "$path" ]; then
		die "release archive is missing EULA.txt"
	fi
	echo "BukaPanel license terms:"
	cat "$path"
}

accept_eula() {
	local accepted="$1"
	if [ "$accepted" = "1" ]; then
		return 0
	fi
	if [ ! -t 0 ]; then
		die "the license terms must be accepted; run non-interactively with --yes"
	fi
	printf 'Do you accept the license terms? [y/N] '
	local answer=""
	IFS= read -r answer || answer=""
	answer="${answer,,}"
	case "$answer" in
	y | yes) return 0 ;;
	*)
		die "the license terms must be accepted to install BukaPanel"
		;;
	esac
}

write_public_keys() {
	local dir="$1"
	mkdir -p "$dir"
	cat > $dir/release-1.pub.pem <<'BUKAPANEL_PUBLIC_KEY'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAYO9V+zSO8YrZlP4txqwuuBAwQIQv3dDFRF4hnCAw7Yg=
-----END PUBLIC KEY-----
BUKAPANEL_PUBLIC_KEY
	cat > $dir/release-2.pub.pem <<'BUKAPANEL_PUBLIC_KEY'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAhcxPm/BGDrRnXbBD79zy4UjA+AimyrEvzIcuhBj56tA=
-----END PUBLIC KEY-----
BUKAPANEL_PUBLIC_KEY
	:
}

have_bootstrap_deps() {
	command -v curl >/dev/null 2>&1 &&
		command -v openssl >/dev/null 2>&1 &&
		command -v tar >/dev/null 2>&1 &&
		[ -s /etc/ssl/certs/ca-certificates.crt ]
}

install_bootstrap_deps() {
	if have_bootstrap_deps; then
		return 0
	fi
	local apt_env=(env DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=a APT_LISTCHANGES_FRONTEND=none)
	local apt_opts=(-o DPkg::Lock::Timeout=1200)
	if ! "${apt_env[@]}" apt-get "${apt_opts[@]}" install -y ca-certificates curl openssl tar; then
		if ! "${apt_env[@]}" apt-get "${apt_opts[@]}" update; then
			die "apt-get update failed"
		fi
		if ! "${apt_env[@]}" apt-get "${apt_opts[@]}" install -y ca-certificates curl openssl tar; then
			die "failed to install dependencies"
		fi
	fi
}

dir_is_executable() {
	local probe="$1/.exec-probe"
	printf '#!/bin/sh\nexit 0\n' > "$probe"
	chmod 0700 "$probe"
	local ok=0
	if "$probe" >/dev/null 2>&1; then
		ok=1
	fi
	rm -f "$probe"
	[ "$ok" -eq 1 ]
}

make_exec_tmpdir() {
	local candidate=""
	local dir=""
	for candidate in "${TMPDIR:-/tmp}" /var/tmp /usr/local/lib; do
		[ -d "$candidate" ] || continue
		dir="$(mktemp -d "${candidate%/}/.bukapanel-install.XXXXXX")" || continue
		if dir_is_executable "$dir"; then
			printf '%s\n' "$dir"
			return 0
		fi
		rm -rf "$dir"
	done
	die "could not find an executable temporary directory (is /tmp mounted noexec?)"
}

cleanup() {
	if [ -n "${tmp:-}" ] && [ -d "$tmp" ]; then
		rm -rf "$tmp"
	fi
}

main() {
	local channel="stable"
	local requested_version=""
	local version_set=0
	local accept_yes=0
	local setup_args=()

	while [ "$#" -gt 0 ]; do
		case "$1" in
		--yes)
			accept_yes=1
			setup_args+=("--yes")
			shift
			;;
		-h | --help)
			usage
			exit 0
			;;
		--channel)
			if [ "$#" -lt 2 ]; then
				die_usage "--channel requires a value"
			fi
			channel="$2"
			shift 2
			;;
		--channel=*)
			channel="${1#*=}"
			shift
			;;
		--version)
			if [ "$#" -lt 2 ]; then
				die_usage "--version requires a value"
			fi
			requested_version="$2"
			version_set=1
			shift 2
			;;
		--version=*)
			requested_version="${1#*=}"
			version_set=1
			shift
			;;
		--)
			shift
			while [ "$#" -gt 0 ]; do
				if [ "$1" = "--yes" ]; then
					accept_yes=1
				fi
				setup_args+=("$1")
				shift
			done
			;;
		*)
			setup_args+=("$1")
			shift
			;;
		esac
	done

	case "$channel" in
	stable | alpha) ;;
	*)
		die_usage "unsupported channel: $channel (expected stable or alpha)"
		;;
	esac

	if [ "$version_set" -eq 1 ] && ! is_valid_version "$requested_version"; then
		die_usage "invalid version: $requested_version"
	fi

	if [ -n "${INSTALL_TEST_EULA_FILE:-}" ]; then
		show_eula "$INSTALL_TEST_EULA_FILE"
		accept_eula "${INSTALL_TEST_EULA_YES:-$accept_yes}"
		exit 0
	fi

	if [ "${INSTALL_ASSUME_ROOT:-}" != "1" ] && [ "$(id -u)" -ne 0 ]; then
		die "must be run as root"
	fi

	local os_release_file="${OS_RELEASE_FILE:-/etc/os-release}"
	if [ ! -r "$os_release_file" ]; then
		die "cannot read OS release file: $os_release_file"
	fi

	local os_id=""
	local os_version=""
	local line key value
	while IFS= read -r line || [ -n "$line" ]; do
		case "$line" in
		'' | '#'*) continue ;;
		esac
		key="${line%%=*}"
		value="${line#*=}"
		value="${value%\"}"
		value="${value#\"}"
		case "$key" in
		ID) os_id="$value" ;;
		VERSION_ID) os_version="$value" ;;
		esac
	done < "$os_release_file"
	os_id="${os_id,,}"

	local supported_systems="Supported systems: Debian 12, Debian 13, Ubuntu 24.04, Ubuntu 26.04 (amd64)"
	local arch=""
	case "$(uname -m)" in
	x86_64 | amd64)
		arch="amd64"
		;;
	*)
		die "unsupported architecture: $(uname -m). $supported_systems"
		;;
	esac

	case "${os_id}:${os_version}" in
	debian:12 | debian:13 | ubuntu:24.04 | ubuntu:26.04) ;;
	*)
		die "unsupported system: ${os_id:-unknown} ${os_version:-unknown}. $supported_systems"
		;;
	esac

	if [ -e /usr/local/lib/bukapanel ]; then
		if [ -f /usr/local/lib/bukapanel/.installed ] || {
			[ -x /usr/local/lib/bukapanel/current/bukapanel ] &&
				[ -f /etc/bukapanel/bukapanel.env ] &&
				[ -f /var/lib/bukapanel/panel.db ]
		}; then
			die "BukaPanel is already installed. Run \`bukapanel update\` instead."
		fi
		die "An incomplete BukaPanel installation was found at /usr/local/lib/bukapanel (no /var/lib/bukapanel/panel.db). Remove /usr/local/lib/bukapanel, /usr/local/bin/bukapanel, and /etc/bukapanel/bukapanel.env, then re-run install.sh."
	fi

	if [ "${INSTALL_TEST_RESOLVE_ONLY:-}" != "1" ]; then
		install_bootstrap_deps
	fi

	tmp=""
	if [ "${INSTALL_TEST_RESOLVE_ONLY:-}" = "1" ]; then
		tmp="$(mktemp -d)"
	else
		tmp="$(make_exec_tmpdir)"
	fi
	trap cleanup EXIT

	local release_url="${BUKAPANEL_RELEASE_URL:-https://raw.githubusercontent.com/adinata-id/bukapanel-release/main}"
	local download_url="${BUKAPANEL_DOWNLOAD_URL:-https://github.com/adinata-id/bukapanel-release/releases/download}"

	local version="$requested_version"
	if [ -z "$version" ]; then
		local fetch_status=0
		local http_status=""
		http_status="$(curl -sSL --connect-timeout 15 --max-time 30 --retry 3 --retry-delay 2 -o "$tmp/channel.json" -w '%{http_code}' "${release_url%/}/channels/${channel}.json")" || fetch_status=$?
		local missing=0
		if [ "$fetch_status" -ne 0 ]; then
			if [ "$fetch_status" -eq 37 ] && [ "$http_status" = "000" ]; then
				missing=1
			else
				die "Could not fetch the ${channel} channel manifest."
			fi
		else
			case "$http_status" in
			2?? | 000) ;;
			404) missing=1 ;;
			*)
				die "Could not fetch the ${channel} channel manifest."
				;;
			esac
		fi
		if [ "$missing" -eq 1 ]; then
			if [ "$channel" = "stable" ]; then
				die "No release is available on the stable channel yet. Use --channel alpha to install a pre-release."
			fi
			die "Could not fetch the alpha channel manifest."
		fi
		version="$(grep -oE '"version"[[:space:]]*:[[:space:]]*"[^"]+"' "$tmp/channel.json" | head -n 1 | sed -E 's/.*"([^"]+)"$/\1/' || true)"
		if ! is_valid_version "$version"; then
			die "channel manifest has no valid version"
		fi
	fi

	if [ "${INSTALL_TEST_RESOLVE_ONLY:-}" = "1" ]; then
		echo "Resolved version: $version"
		exit 0
	fi

	local artifact="bukapanel_${version}_linux_${arch}.tar.gz"
	local download_base="${download_url%/}/v${version}"

	curl -fsSL --connect-timeout 15 --max-time 300 --retry 3 --retry-delay 2 "$download_base/$artifact" -o "$tmp/$artifact"
	curl -fsSL --connect-timeout 15 --max-time 60 --retry 3 --retry-delay 2 "$download_base/SHA256SUMS" -o "$tmp/SHA256SUMS"
	curl -fsSL --connect-timeout 15 --max-time 60 --retry 3 --retry-delay 2 "$download_base/SHA256SUMS.sig" -o "$tmp/SHA256SUMS.sig"

	write_public_keys "$tmp/keys"
	local keys=("$tmp/keys"/*.pub.pem)
	if [ ! -e "${keys[0]}" ]; then
		die "no release signing keys embedded"
	fi

	local verified=0
	local signing_key
	for signing_key in "${keys[@]}"; do
		if [ -f "$signing_key" ] && openssl pkeyutl -verify -pubin -inkey "$signing_key" -rawin -in "$tmp/SHA256SUMS" -sigfile "$tmp/SHA256SUMS.sig" >/dev/null 2>&1; then
			verified=1
			break
		fi
	done
	if [ "$verified" -ne 1 ]; then
		die "release signature verification failed"
	fi

	if ! awk -v f="$artifact" '$2 == f { found=1 } END { exit !found }' "$tmp/SHA256SUMS"; then
		die "release checksum file does not list $artifact"
	fi
	if ! (cd "$tmp" && sha256sum -c --ignore-missing SHA256SUMS >/dev/null); then
		die "release checksum verification failed"
	fi

	mkdir -p "$tmp/extract"
	tar -xzf "$tmp/$artifact" -C "$tmp/extract"
	local src="$tmp/extract/bukapanel_${version}_linux_${arch}"
	if [ ! -x "$src/bukapanel" ]; then
		die "release archive is missing bukapanel binary"
	fi

	show_eula "$src/EULA.txt"
	accept_eula "$accept_yes"

	"$src/bukapanel" setup --channel "$channel" "${setup_args[@]}"
}

main "$@"
