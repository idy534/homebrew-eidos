#!/usr/bin/env bash
# Install the latest (or EIDOS_VERSION) Eidos release from GitHub into /Applications.
# Usage: curl -fsSL https://raw.githubusercontent.com/idy534/homebrew-eidos/main/install.sh | bash
set -euo pipefail

REPO="idy534/Eidos"
VERSION="${EIDOS_VERSION:-latest}"
APP="/Applications/Eidos.app"

if [[ "$(uname -s)" != "Darwin" || "$(uname -m)" != "arm64" ]]; then
  echo "Eidos currently supports Apple Silicon macOS only." >&2
  exit 1
fi

if [[ "$VERSION" == "latest" ]]; then
  VERSION="$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
    | sed -n 's/.*"tag_name": *"v\{0,1\}\([^"]*\)".*/\1/p' | head -1)"
fi
if [[ -z "$VERSION" ]]; then
  echo "Could not determine the latest version." >&2
  exit 1
fi

NAME="Eidos-$VERSION-mac-arm64.dmg"
BASE="https://github.com/$REPO/releases/download/v$VERSION"
TMP="$(mktemp -d)"
MNT="$TMP/mnt"
cleanup() {
  hdiutil detach "$MNT" -quiet 2>/dev/null || true
  rm -rf "$TMP"
}
trap cleanup EXIT

echo "Downloading Eidos $VERSION ..."
curl -fL --progress-bar -o "$TMP/$NAME" "$BASE/$NAME"
if curl -fsSL -o "$TMP/$NAME.sha256" "$BASE/$NAME.sha256"; then
  (cd "$TMP" && shasum -a 256 -c "$NAME.sha256")
else
  echo "WARNING: no .sha256 published for $VERSION; skipping checksum verification." >&2
fi

mkdir -p "$MNT"
hdiutil attach "$TMP/$NAME" -nobrowse -readonly -mountpoint "$MNT" -quiet

pkill -x Eidos 2>/dev/null || true
rm -rf "$APP"
ditto "$MNT/Eidos.app" "$APP"
# curl downloads carry no quarantine flag; clear it anyway in case of a manual download.
xattr -dr com.apple.quarantine "$APP" 2>/dev/null || true

echo "Installed to $APP"
