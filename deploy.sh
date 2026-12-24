#!/bin/bash
set -e

REGISTRY_URL="docker.jdbarad.duckdns.org"
REGISTRY_USER="jd"
REGISTRY_PW="@JDbarad1010"
IMAGE_NAME="raktacare-web"
VERSION="latest"

RELEASE_PATH="$REGISTRY_URL/$IMAGE_NAME:$VERSION"

echo "--- Logging into Registry ---"
echo "$REGISTRY_PW" | docker login "$REGISTRY_URL" -u "$REGISTRY_USER" --password-stdin

echo "--- Setting up Buildx Builder ---"
if ! docker buildx inspect multi-builder >/dev/null 2>&1; then
    docker buildx create --name multi-builder --driver docker-container
fi
docker buildx use multi-builder

echo "--- Building and Pushing Multi-Arch Web Image ---"
docker buildx build --platform linux/amd64,linux/arm64 -t "$RELEASE_PATH" --push .

echo "--- All Done! ---"
