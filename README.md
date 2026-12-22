<div align="center">

<img src="assets/nors-mark.svg" alt="Nors logo" width="130">

# nors

**Personal ops notes that ride a PocketBase instance you already run.**

[**Install →**](#install)

[![CI](https://img.shields.io/github/actions/workflow/status/burakboduroglu/nors/build.yml?branch=main&label=ci&style=flat-square)](https://github.com/burakboduroglu/nors/actions/workflows/build.yml)
[![npm](https://img.shields.io/npm/v/@burakboduroglu/nors?style=flat-square)](https://www.npmjs.com/package/@burakboduroglu/nors)
[![Release](https://img.shields.io/github/v/release/burakboduroglu/nors?style=flat-square)](https://github.com/burakboduroglu/nors/releases)
[![License](https://img.shields.io/github/license/burakboduroglu/nors?style=flat-square)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/burakboduroglu/nors?style=flat-square)](https://github.com/burakboduroglu/nors/commits)

![SolidJS](https://img.shields.io/badge/SolidJS-UI-000?style=flat-square&logo=solid)
![Vite](https://img.shields.io/badge/Vite-build-000?style=flat-square&logo=vite)
![PocketBase](https://img.shields.io/badge/PocketBase-backend-000?style=flat-square&logo=pocketbase)
![Bun](https://img.shields.io/badge/Bun-package%20manager-000?style=flat-square&logo=bun)

</div>

---

Nors is not an application you deploy. It is one migration, one summary hook
and one static page, copied into a PocketBase directory you already have. The
database, auth, HTTP server and backups are already running — a dedicated notes
app would duplicate all of them.

![Nors dashboard — note cards with kind tabs](assets/screenshot-dash.png)

## What it is

Notes live as cards on a dashboard, filed under four kinds: Diagram, Runbook,
Reference, Scratch. An agent drafts in markdown, you publish from the panel —
paste a blob, fix the title, pick a kind, done. Bodies render as markdown and
Mermaid fences become diagrams in the reader.

Writing stays minimal on purpose: title, kind, pinned, body. The slug grows
out of the title and the summary out of the first clean body line, so there
is nothing else to fill in.

## Highlights

| Feature | How it works |
| ------- | ------------ |
| **No infrastructure of its own** | Files copied into an existing PocketBase. No container, no second database, no extra port. |
| **Write four things, nothing else** | Title, kind, pinned, body. Slug and summary derive themselves. |
| **Diagrams without a plugin** | Mermaid loads only on pages that hold a fence; everything else never downloads it. |
| **Order by dragging** | Native HTML5 drag-and-drop renumbers `sort`; pinned cards stay first by construction. No DnD library. |
| **Seeds are upserts** | `bun run import-seeds` matches by slug — re-running updates instead of duplicating. |
| **Unsaved work asks first** | Leaving the editor with edits pops a guard instead of silently dropping the draft. |
| **No telemetry** | Zero outbound requests. The page talks to your PocketBase and nothing else. |

![Nors reader — CLI shelf note with rendered Mermaid diagrams](assets/screenshot-reader.png)

## Footprint

Measured with `du`:

| | |
| --- | --- |
| Installed files | **3.6 MB** — migration 4 KB, page the rest |
| First visit | **~138 KB** — entry JS ~121 KB (gzip ~41 KB, including the DOMPurify sanitiser), CSS ~17 KB |
| The other 3.4 MB | Mermaid diagram chunks, fetched only when a reader page holds a fence |
| Database growth | one `nors_notes` row per note, inside the existing `pb_data` |
| Extra processes | none |
| Extra ports | none |

If PocketBase is already running, the marginal cost of Nors is the file sizes.

## Install

Install into a PocketBase directory with the packaged CLI:

```bash
bunx @burakboduroglu/nors install /path/to/pocketbase
```

This copies the migration, hook and built page; it never touches `pb_data`.
Then restart PocketBase so the migration runs. **If it was already running,
stop it before copying and start it afterwards** — PocketBase watches its
directories and can race a service manager doing the same.

For a source checkout and a remote host, `deploy/install.sh` performs the
stop → copy → start sequence. It defaults to PocketBase in `/opt/pocketbase`
under a systemd service named `pocketbase`; override with `PB_DIR` and
`PB_SERVICE`. The page is not committed, so build it first:

```bash
bun install --cwd web && bun run build
ssh host mkdir -p /tmp/nors-stage
scp -r pb_migrations pb_hooks pb_public deploy/install.sh host:/tmp/nors-stage/
ssh host
sudo /tmp/nors-stage/install.sh /tmp/nors-stage
```

The page is served at `/nors/`. Put `/nors` and
`/api/collections/nors_notes` behind an access gate such as Cloudflare Access;
see [`deploy/access-caddy.md`](deploy/access-caddy.md).

A source checkout also carries three seed notes (`seeds/`, including
`example-server`). Load them through the API:

```bash
NORS_PB_URL=https://your.host NORS_PB_EMAIL=... NORS_PB_PASSWORD=... \
  bun run import-seeds
```

## Requirements and stack

A PocketBase instance you already run. The install CLI declares Node.js 18 or
later; building from source uses Bun.

PocketBase handles storage, auth and HTTP. The SolidJS + Vite UI compiles to
static files under `pb_public/nors/`. `marked` renders markdown, Mermaid loads
on demand, and there is no CSS library and no UI server.

## How it works

```
browser ──▶ /nors/                            static page, superuser login
browser ──▶ /api/collections/nors_notes/*      superuser only, CRUD + reorder
Glance  ──▶ 127.0.0.1:8090/api/nors/summary    counts + recent titles
agent   ──▶ drafts markdown ──▶ editor ──▶ publish
```

Routes are hashes: `#/` dashboard, `#/n/<slug>` reader,
`#/edit/<slug|$new>` editor. `/nors/?new=1` is the stable external entry point
for a new note; it consumes the query and opens the `$new` editor route.

## Security

The `nors_notes` collection has null API rules, which in PocketBase means
superuser only. The dashboard holds a superuser token in localStorage — anyone
with the browser profile has the keys, documented rather than hidden. There is
no audit log and no second user; this is a single-operator surface meant to sit
behind an access gate, not a multi-user app.

The Glance summary hook has no PocketBase authentication because Glance reads
it over loopback. The public reverse proxy must return `404` for the exact
`/api/nors/summary` path. Do not expose this endpoint publicly: it includes
recent note titles. The proxy rule is in
[`deploy/access-caddy.md`](deploy/access-caddy.md) and the widget setup in
[`deploy/glance.md`](deploy/glance.md).

## What it deliberately does not do

No in-app LLM calls. No public notes or team sharing. No wiki search, tag
graph, or version history UI. No reminders. It does not replace a vault or a
knowledge base — it is the live dashboard above them.

## Project layout

```
bin/nors.js              install CLI
pb_migrations/           the nors_notes collection
pb_hooks/                Glance summary endpoint
web/                     SolidJS + Vite UI, built into pb_public/nors/
scripts/import-seeds.ts  seed importer
seeds/                   seed notes
deploy/                  installer, proxy and Glance notes
assets/                  logo, screenshots, social preview
docs/                    specs and plans
```

## Development

Source lives in `web/`. The shipped page is built output — `pb_public/nors/`
is not committed; `prepack` builds it into the npm tarball.

```bash
bun install --cwd web
bun run build      # root script — emits pb_public/nors/
bun run dev        # local UI; /api proxied to :8090 (NORS_PB_PORT to move it)
bun run lint       # Biome, lint only; fetched by bunx, nothing to install
```

Releases are cut by release-please from Conventional Commit messages; merging
its release pull request publishes to npm. See [RELEASE.md](RELEASE.md).

The GitHub social preview is `assets/social-preview.png`, rendered from the
SVG beside it and uploaded by hand under Settings > General > Social preview.

Against a tunneled remote PocketBase: `ssh -N -L 8090:127.0.0.1:8090 host`,
then `bun run dev` — the browser stays on localhost, so neither CORS nor an
access gate is in the path.

## Contributing

Bug reports and small, focused fixes are welcome; Nors is deliberately narrow, so open an issue before building anything substantial.

- [**Contributing guide**](CONTRIBUTING.md) — setup, layout, checks, commits, pull requests
- [**Code of Conduct**](CODE_OF_CONDUCT.md) — how we treat each other here
- [**Security policy**](SECURITY.md) — what Nors touches, and how to report a vulnerability privately
- [**Changelog**](CHANGELOG.md) — what changed in each release

## License

Released under the [MIT License](LICENSE).

<div align="center">
<sub>Built by <a href="https://github.com/burakboduroglu">Burak Boduroğlu</a></sub>
</div>
