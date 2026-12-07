#!/bin/bash
set -euo pipefail

BASE="ghcr.io/ublue-os/bluefin:stable"
podman pull "$BASE"

KVER=$(podman run --rm "$BASE" rpm -q kernel --qf '%{VERSION}-%{RELEASE}.%{ARCH}')
FEDORA=$(podman run --rm "$BASE" rpm -E %fedora)
TAG="coreos-stable-${FEDORA}-${KVER}"

echo ">> Noyau : $KVER — tag akmods : $TAG"
podman build --build-arg AKMODS_TAG="$TAG" -t bluefin-mac .
