#!/usr/bin/env bash
# builds the image, starts it, and checks /health
# usage: ./check-image.sh IMAGE
set -euo pipefail

image="${1:?give an image name}"

docker build -t "$image" .
id="$(docker run -d -p 127.0.0.1:8000:8000 "$image")"
trap 'docker rm -f "$id" >/dev/null' EXIT

for _ in $(seq 10); do
  if curl -fsS http://127.0.0.1:8000/health; then
    echo " app is healthy"
    exit 0
  fi
  sleep 1
done

echo "app did not start, logs:"
docker logs "$id"
exit 1
