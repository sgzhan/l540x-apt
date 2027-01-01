#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export GNUPGHOME="${GNUPGHOME:-$HOME/.config/l540x-apt-gpg}"
KEY_ID="${KEY_ID:-apt@hemap.top}"
SUITE="bookworm"
COMP="main"
ARCH="arm64"
BIN_DIR="$ROOT/dists/$SUITE/$COMP/binary-$ARCH"

cd "$ROOT"
mkdir -p "$BIN_DIR"
touch "$ROOT/.nojekyll"

# Verify dpkg-scanpackages / apt-ftparchive availability
if command -v apt-ftparchive >/dev/null 2>&1; then
  apt-ftparchive packages pool/main > "$BIN_DIR/Packages"
else
  dpkg-scanpackages --arch "$ARCH" pool/main /dev/null > "$BIN_DIR/Packages"
fi
gzip -9knf "$BIN_DIR/Packages"
xz -9kf "$BIN_DIR/Packages"

# Generate Release file
DATE_UTC=$(LC_ALL=C date -Ru)
RELEASE="$ROOT/dists/$SUITE/Release"
{
  echo "Origin: L540x-APT"
  echo "Label: L540x-APT"
  echo "Suite: $SUITE"
  echo "Codename: $SUITE"
  echo "Date: $DATE_UTC"
  echo "Architectures: $ARCH"
  echo "Components: $COMP"
  echo "Description: HUAWEI QingYun L540x-A101 (Kirin 9000C / Maleoon 910) Debian 12 ARM64 GPU & Media APT Repository"
  for algo in MD5Sum:md5sum SHA1:sha1sum SHA256:sha256sum SHA512:sha512sum; do
    hdr="${algo%%:*}"
    cmd="${algo##*:}"
    echo "${hdr}:"
    for rel in "$COMP/binary-$ARCH/Packages" "$COMP/binary-$ARCH/Packages.gz" "$COMP/binary-$ARCH/Packages.xz"; do
      f="$ROOT/dists/$SUITE/$rel"
      sz=$(stat -c %s "$f")
      h=$("$cmd" "$f" | awk '{print $1}')
      printf " %s %16d %s\n" "$h" "$sz" "$rel"
    done
  done
} > "$RELEASE"

rm -f "$ROOT/dists/$SUITE/Release.gpg" "$ROOT/dists/$SUITE/InRelease"
gpg --batch --yes --digest-algo SHA256 --local-user "$KEY_ID" -abs -o "$ROOT/dists/$SUITE/Release.gpg" "$RELEASE"
gpg --batch --yes --digest-algo SHA256 --local-user "$KEY_ID" --clearsign -o "$ROOT/dists/$SUITE/InRelease" "$RELEASE"

(cd "$ROOT/pool/main" && sha256sum *.deb | sort -k2) > "$ROOT/packages.sha256"
echo "APT metadata built and signed OK:"
cat "$ROOT/packages.sha256"
