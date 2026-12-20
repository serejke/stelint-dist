#!/bin/sh
# Installs the `stelint` binary from the GitHub releases of stelint.
#
#   curl -fsSL https://github.com/serejke/stelint-dist/releases/latest/download/install.sh | sh
#
# The source code of stelint is private. The public repository
# `serejke/stelint-dist` holds the releases. Thus the script downloads with
# `curl` or `wget`, and it does not use `gh`.
#
# The environment can change these values:
#
# - `STELINT_VERSION`: the version to install, for example 0.1.0. The
#   default is the last release.
# - `STELINT_INSTALL_DIR`: the folder of the binary. The default is
#   `~/.local/bin`.
# - `STELINT_RELEASES_URL`: the URL of the releases. The default is the
#   releases of `serejke/stelint-dist`.
#
# To install a newer stelint, run this script again.

set -eu

repository="serejke/stelint-dist"
releases_url="${STELINT_RELEASES_URL:-https://github.com/$repository/releases}"
install_dir="${STELINT_INSTALL_DIR:-$HOME/.local/bin}"
version="${STELINT_VERSION:-latest}"

fail() {
    echo "install.sh: $*" >&2
    exit 1
}

# The target of the release file for this computer: the CPU and the
# operating system, for example `x86_64-unknown-linux-musl`.
target() {
    case "$(uname -s)" in
        Linux) os=unknown-linux-musl ;;
        Darwin) os=apple-darwin ;;
        *) fail "stelint has no release for $(uname -s). Build it with cargo." ;;
    esac
    case "$(uname -m)" in
        x86_64 | amd64) arch=x86_64 ;;
        arm64 | aarch64) arch=aarch64 ;;
        *) fail "stelint has no release for $(uname -m). Build it with cargo." ;;
    esac
    echo "$arch-$os"
}

download() {
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$1" -o "$2"
    elif command -v wget >/dev/null 2>&1; then
        wget -q "$1" -O "$2"
    else
        fail "install curl or wget"
    fi
}

sha256() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$1" | cut -d ' ' -f 1
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$1" | cut -d ' ' -f 1
    fi
}

archive="stelint-$(target).tar.gz"
if [ "$version" = latest ]; then
    url="$releases_url/latest/download/$archive"
else
    url="$releases_url/download/v${version#v}/$archive"
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM

echo "install.sh: downloading $url"
download "$url" "$tmp/$archive" || fail "cannot download $url"
download "$url.sha256" "$tmp/$archive.sha256" || fail "cannot download $url.sha256"

expected=$(cut -d ' ' -f 1 "$tmp/$archive.sha256")
actual=$(sha256 "$tmp/$archive")
if [ -z "$actual" ]; then
    echo "install.sh: no sha256sum or shasum, so the checksum is not checked" >&2
elif [ "$actual" != "$expected" ]; then
    fail "the checksum of $archive is $actual, and the release gives $expected"
fi

tar -xzf "$tmp/$archive" -C "$tmp"
mkdir -p "$install_dir"
cp "$tmp/stelint" "$install_dir/stelint.tmp"
chmod 755 "$install_dir/stelint.tmp"
mv "$install_dir/stelint.tmp" "$install_dir/stelint"

echo "install.sh: installed $("$install_dir/stelint" --version) in $install_dir"
case ":$PATH:" in
    *":$install_dir:"*) ;;
    *) echo "install.sh: add $install_dir to PATH" ;;
esac
cat <<EOF

Next steps:
  stelint model update   install Stanza, the part-of-speech tagger (needs uv)
  stelint init           write .stelint/config.toml and the writing guides of a project
EOF
