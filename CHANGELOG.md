# Changelog

All notable changes to nors are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project
follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.4] - 2026-09-27

Earlier versions are recorded only in the git history.

### Added

- Roomier editor, full-width preview, loading spinners and formatting
  shortcuts.

### Changed

- The page is built at publish time and is no longer committed.

### Fixed

- An expired session returns to the login form and keeps unsaved edits.
- The installer clears the page directory before copying the new build.
- Malformed slugs are rejected before the note filter is built.
- The summary endpoint labels notes with the current kind names.
- Rendered markdown is sanitised before it reaches the page.
