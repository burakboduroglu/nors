# Releasing

Package: **`@burakboduroglu/nors`**. The CLI binary is **`nors`**.

Releases are cut by [release-please](https://github.com/googleapis/release-please). It keeps a release pull request open against `main` that bumps `package.json` and writes `CHANGELOG.md` from the Conventional Commit messages. Do not bump the version or push tags by hand.

## 1. Merge the release pull request

Merging it creates the `vX.Y.Z` tag and the GitHub Release, with the changelog entries as its notes.

## 2. Publish

The `release` job in [`.github/workflows/release-please.yml`](.github/workflows/release-please.yml) then:

1. Stops if the tag disagrees with `package.json`, before anything is published, because npm never releases a version number back.
2. Installs the UI dependencies, runs lint and the build, then asks the CLI for its version.
3. Publishes to npm through [trusted publishing](https://docs.npmjs.com/trusted-publishers/): no token, npm trusts this workflow over OIDC and records provenance. `prepack` rebuilds the page into the tarball.

If it fails before the npm publish, fix the cause and run the `Release Please` workflow manually with the tag; a manual run only publishes. A fix that needs a new commit needs a new release.

The trusted publisher is set on npmjs.com under the package's Settings: GitHub Actions, user `burakboduroglu`, repository `nors`, workflow `release-please.yml`. The publish job must stay in that file; moving it to a called workflow breaks the match.

## 3. Verify

```bash
bun info @burakboduroglu/nors version
bunx @burakboduroglu/nors@latest --version
```
