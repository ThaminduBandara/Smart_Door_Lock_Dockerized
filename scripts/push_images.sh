#!/usr/bin/env bash
set -euo pipefail

# Usage:
# DOCKERHUB_USER=myuser TAG=1.0 ./scripts/push_images.sh

DOCKERHUB_USER=${DOCKERHUB_USER:-}
TAG=${TAG:-latest}

if [ -z "$DOCKERHUB_USER" ]; then
  echo "Error: set DOCKERHUB_USER environment variable. Example: DOCKERHUB_USER=myuser $0"
  exit 1
fi

echo "Docker Hub user: $DOCKERHUB_USER"
echo "Image tag: $TAG"

echo "Logging into Docker Hub..."
docker login --username "$DOCKERHUB_USER" || { echo "docker login failed"; exit 1; }

echo "Building backend image..."
docker build -t "$DOCKERHUB_USER/sdl_backend:$TAG" -f smart_door_lock/Dockerfile ./smart_door_lock

echo "Pushing backend image..."
docker push "$DOCKERHUB_USER/sdl_backend:$TAG"

echo "Building frontend image..."
docker build -t "$DOCKERHUB_USER/sdl_frontend:$TAG" -f SmartDoorLock/Dockerfile ./SmartDoorLock

echo "Pushing frontend image..."
docker push "$DOCKERHUB_USER/sdl_frontend:$TAG"

echo "All done. Pushed images:"
echo "  $DOCKERHUB_USER/sdl_backend:$TAG"
echo "  $DOCKERHUB_USER/sdl_frontend:$TAG"
