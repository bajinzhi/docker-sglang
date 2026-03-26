#!/usr/bin/env sh
set -eu

if ! command -v docker >/dev/null 2>&1; then
    echo "docker command not found. Please install Docker Desktop or Docker Engine first." >&2
    exit 1
fi

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PROJECT_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
IMAGE_TAG=${IMAGE_TAG:-sglang:0.5.6-cu124-4090}

exec docker build "$@" -f "$SCRIPT_DIR/Dockerfile.cuda12.4.4090" -t "$IMAGE_TAG" "$PROJECT_ROOT"
