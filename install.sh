#!/usr/bin/env bash
# Installer for BukaPanel.
#
# Test hooks:
#   OS_RELEASE_FILE      Overrides the OS release file (default /etc/os-release).
#   INSTALL_ASSUME_ROOT=1 Skips the root-uid check.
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
  --db <mariadb|mysql|postgresql|none>  Database engine to install (default: mariadb)
  --force                   Continue when a web server or PHP is already installed
  -h, --help                Show this help and exit
  --                        Pass all remaining arguments to bukapanel setup

Any other arguments are passed to bukapanel setup, for example:
  --email admin@example.com --hostname panel.example.com --port 8443 --yes
  --db postgresql

Supported systems: Debian 12, Debian 13, Ubuntu 24.04, Ubuntu 26.04 (amd64, arm64).

Environment variables:
  BUKAPANEL_RELEASE_URL   Base URL for channel manifests
  BUKAPANEL_DOWNLOAD_URL  Base URL for release downloads
EOF
}

is_valid_version() {
	[[ "$1" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z]+(\.[0-9A-Za-z]+)*)?$ ]]
}

write_public_keys() {
	local dir="$1"
	mkdir -p "$dir"
	cat > $dir/release-1.pub.pem <<'BUKAPANEL_PUBLIC_KEY'
-----BEGIN PUBLIC KEY-----
MCowBQYDK2VwAyEAYO9V+zSO8YrZlP4txqwuuBAwQIQv3dDFRF4hnCAw7Yg=
-----END PUBLIC KEY-----
BUKAPANEL_PUBLIC_KEY
	:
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
	local setup_args=()

	while [ "$#" -gt 0 ]; do
		case "$1" in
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

	local supported_systems="Supported systems: Debian 12, Debian 13, Ubuntu 24.04, Ubuntu 26.04"
	local arch=""
	case "$(uname -m)" in
	x86_64 | amd64)
		arch="amd64"
		;;
	aarch64 | arm64)
		arch="arm64"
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
		die "BukaPanel is already installed. Run \`bukapanel update\` instead."
	fi

	if ! apt-get install -y ca-certificates curl openssl tar; then
		if ! apt-get update; then
			die "apt-get update failed"
		fi
		if ! apt-get install -y ca-certificates curl openssl tar; then
			die "failed to install dependencies"
		fi
	fi

	local tmp=""
	tmp="$(mktemp -d)"
	trap cleanup EXIT

	local release_url="${BUKAPANEL_RELEASE_URL:-https://raw.githubusercontent.com/adinata-id/bukapanel-release/main}"
	local download_url="${BUKAPANEL_DOWNLOAD_URL:-https://github.com/adinata-id/bukapanel-release/releases/download}"

	local version="$requested_version"
	if [ -z "$version" ]; then
		curl -fsSL "${release_url%/}/channels/${channel}.json" -o "$tmp/channel.json"
		version="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$tmp/channel.json" | head -n 1)"
		if ! is_valid_version "$version"; then
			die "channel manifest has no valid version"
		fi
	fi

	local artifact="bukapanel_${version}_linux_${arch}.tar.gz"
	local download_base="${download_url%/}/v${version}"

	curl -fsSL "$download_base/$artifact" -o "$tmp/$artifact"
	curl -fsSL "$download_base/SHA256SUMS" -o "$tmp/SHA256SUMS"
	curl -fsSL "$download_base/SHA256SUMS.sig" -o "$tmp/SHA256SUMS.sig"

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

	"$src/bukapanel" setup --channel "$channel" "${setup_args[@]}"
}

main "$@"
