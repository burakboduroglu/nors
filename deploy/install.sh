#!/usr/bin/env bash
# Nors install: runs on the PocketBase host, as root.
# Deploy order is stop -> copy -> start (a restart on changed
# migrations/hooks can hang until the service stop timeout).
# Override the defaults with PB_DIR and PB_SERVICE.
set -euo pipefail

STAGE="${1:?usage: sudo ./install.sh <stagedir>}"
PB_DIR="${PB_DIR:-/opt/pocketbase}"
PB_SERVICE="${PB_SERVICE:-pocketbase}"
MIG="$PB_DIR/pb_migrations"
HOOK="$PB_DIR/pb_hooks"
PUB="$PB_DIR/pb_public/nors"

systemctl stop "$PB_SERVICE"

cp "$STAGE"/pb_migrations/*.js "$MIG"/
chown --reference="$MIG" "$MIG"/*.js

cp "$STAGE"/pb_hooks/nors.pb.js "$HOOK"/
chown --reference="$HOOK" "$HOOK"/nors.pb.js

rm -rf "$PUB"
cp -r "$STAGE"/pb_public/nors "$PUB"
chown -R --reference="$(dirname "$PUB")" "$PUB"

systemctl start "$PB_SERVICE"
systemctl is-active "$PB_SERVICE"
