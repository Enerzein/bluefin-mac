#!/bin/bash
set -euo pipefail

BASE="ghcr.io/ublue-os/bluefin:stable"
podman pull "$BASE"

KVER=$(podman run --rm "$BASE" rpm -q kernel --qf '%{VERSION}-%{RELEASE}.%{ARCH}')
FEDORA=$(podman run --rm "$BASE" rpm -E %fedora)
TAG="coreos-stable-${FEDORA}-${KVER}"

echo ">> Noyau : $KVER — tag akmods : $TAG"
VERSION="${FEDORA}.$(date +%Y%m%d)"
echo ">> Version de l'image : $VERSION"
podman build \
  --build-arg AKMODS_TAG="$TAG" \
  --build-arg IMAGE_VERSION="$VERSION" \
  -t bluefin-mac .
