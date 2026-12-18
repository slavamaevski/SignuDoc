#!/usr/bin/env bash
# Build the app natively, then pack it into a linux/amd64 image and push it.
#   deploy/estario/build-image.sh            # tag = short commit
set -euo pipefail
cd "$(dirname "$0")/../.."
tag="${1:-$(git rev-parse --short=12 HEAD)}"
image="ghcr.io/slavamaevski/signudoc:${tag}"
npm ci
NEXT_OUTPUT=standalone npx next build
docker buildx build --platform linux/amd64 -f deploy/estario/Dockerfile \
  -t "$image" --push .
echo "$image"
