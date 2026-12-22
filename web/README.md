# Nors web UI

The Solid + Vite page that PocketBase serves at `/nors/`.

```bash
bun install
bun run dev
```

In development, `/api` is proxied to PocketBase on `127.0.0.1:8090`. Set
`NORS_PB_PORT` to use another port.

```bash
bun run build     # removes ../pb_public/nors, runs tsc -b, then vite build
bun run preview
```

The build output in `../pb_public/nors` is not committed. The root `prepack`
script builds it into the npm tarball.
