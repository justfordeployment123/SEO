#!/usr/bin/env bash
# Simple rsync-based deploy to a VPS.
#
# Usage:
#   1. Edit USER, HOST, REMOTE_DIR below.
#   2. Make sure SSH key auth works: ssh $USER@$HOST
#   3. ./deploy.sh
#
# Skips files that don't belong in the deploy (.git, configs, etc.)

set -euo pipefail

USER="root"
HOST="your.vps.ip"
REMOTE_DIR="/var/www/sunnyside"

echo "→ deploying to $USER@$HOST:$REMOTE_DIR"

rsync -avz --delete \
  --exclude=".git/" \
  --exclude=".gitignore" \
  --exclude=".claude/" \
  --exclude=".DS_Store" \
  --exclude="deploy.sh" \
  --exclude="Dockerfile" \
  --exclude="docker/" \
  --exclude="docker-compose.yml" \
  --exclude="nginx.conf" \
  --exclude="README.md" \
  ./ "$USER@$HOST:$REMOTE_DIR/"

echo "→ reloading nginx on $HOST"
ssh "$USER@$HOST" "sudo nginx -t && sudo systemctl reload nginx"

echo "✓ done"
