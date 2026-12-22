# Contributing to nors

Thanks for looking. Nors is deliberately small: one migration, one summary hook and one static page on top of a PocketBase you already run. The useful contributions are usually small too.

Before building anything substantial, open an issue and check the direction is wanted. **In-app LLM calls, public notes or team sharing, wiki search, a tag graph, version history UI and reminders are out of scope.**

Please read the [Code of Conduct](CODE_OF_CONDUCT.md) before participating.

## Getting started

**Requirements:** [bun](https://bun.com), and a local PocketBase on port 8090 for the UI to talk to (`NORS_PB_PORT` moves it).

```bash
git clone https://github.com/burakboduroglu/nors.git
cd nors
bun install --cwd web
bun run dev
```

| Command                 | What it does                                  |
| ----------------------- | --------------------------------------------- |
| `bun install --cwd web` | Installs the UI dependencies                  |
| `bun run dev`           | Local UI, `/api` proxied to PocketBase        |
| `bun run build`         | Type-checks and builds into `pb_public/nors/` |
| `bun run lint`          | Biome, lint only                              |

There is no test suite. CI builds the UI, checks the built files exist, and lints; verify behaviour changes by hand and say how in the pull request.

## Where the code lives

```
bin/nors.js              install CLI
pb_migrations/           the nors_notes collection
pb_hooks/                Glance summary endpoint
web/                     SolidJS + Vite UI
scripts/import-seeds.ts  seed importer
seeds/                   seed notes
deploy/                  installer, proxy and Glance notes
```

## Commits

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org):

```
feat: add formatting shortcuts to the editor
fix: reject malformed slugs
docs: clarify the proxy guard
chore: tooling, dependencies, release prep
```

Use the imperative mood, keep the subject under ~72 characters, and put the reasoning in the body when the change is not self-evident. No emoji.

## Pull requests

Branch from `main`, keep the change focused, and fill in the template. Say what changed, why, and how you verified it.

Do not edit `CHANGELOG.md` or the version by hand: release-please writes both from the commit messages, and merging its release pull request publishes the release ([RELEASE.md](RELEASE.md)).

Do not commit secrets, tokens, built output, or machine-specific hostnames and paths.

## Reporting

- **Bugs and ideas:** [the issue tracker](https://github.com/burakboduroglu/nors/issues)
- **Vulnerabilities:** privately, per [SECURITY.md](SECURITY.md) — never as a public issue

Thank you for contributing.
