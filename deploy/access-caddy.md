# Access, Caddy and deploy

Example setup for a PocketBase host called `example-host`, serving
`notes.example.com`. Replace both with your own names.

## Caddy

Nors needs no route of its own: PocketBase serves `pb_public/nors/` at
`/nors/`. The one rule to add keeps the loopback-only widget endpoint off the
public side.

```caddyfile
notes.example.com {
	respond /api/nors/summary 404
	reverse_proxy 127.0.0.1:8090
}
```

## Access control

Put an auth layer in front of these paths, for example with Cloudflare Access:

1. `notes.example.com/nors`
2. `notes.example.com/api/collections/nors_notes`

Apply the Caddy rule above before installing the PocketBase hook.

## Deploy

From the repository root on your workstation, stage and copy:

```bash
(cd web && bun install) && bun run build
rm -rf /tmp/nors-stage && mkdir -p /tmp/nors-stage
cp -r pb_migrations pb_hooks pb_public deploy/install.sh /tmp/nors-stage/
scp -r /tmp/nors-stage example-host:/tmp/
ssh example-host
```

Then, on `example-host`, install:

```bash
sudo /tmp/nors-stage/install.sh /tmp/nors-stage
```

The installer defaults to `/opt/pocketbase` and the `pocketbase` service. For
other values:

```bash
sudo PB_DIR=/srv/pocketbase PB_SERVICE=pb /tmp/nors-stage/install.sh /tmp/nors-stage
```

## Seed notes

Seeds go through the API, not the installer. With PocketBase reachable on
`127.0.0.1:8090` (locally or through a tunnel):

```bash
NORS_PB_URL=http://127.0.0.1:8090 NORS_PB_EMAIL=... NORS_PB_PASSWORD=... \
  bun run import-seeds
```
