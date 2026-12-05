#!/bin/bash
set -euo pipefail

APP_PORT=$(curl -s -H "Metadata-Flavor: Google" \
  http://metadata.google.internal/computeMetadata/v1/instance/attributes/APP_PORT)

mkdir -p /opt/app && cd /opt/app
echo "OK from $(hostname)" > index.html
nohup python3 -m http.server "$APP_PORT" >/var/log/app.log 2>&1 &