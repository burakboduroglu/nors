# Security Policy

## Supported versions

Only the latest release is supported. There are no maintenance branches — a fix
ships in the next version rather than as a patch to an older one.

| Version | Status               |
| ------- | -------------------- |
| 0.1.x   | Supported            |
| < 0.1   | Unsupported, upgrade |

## What Nors touches

Worth knowing before you report, and before you install:

- **Notes are superuser only.** The `nors_notes` collection has null API rules,
  which in PocketBase means only a superuser can read or write it.
- **The dashboard stores a superuser token in localStorage.** Anyone with the
  browser profile has the keys. Note bodies are sanitised with DOMPurify before
  rendering, and there is no audit log and no second user.
- **The summary endpoint is unauthenticated.** `GET /api/nors/summary` is meant
  to be read over loopback and returns counts and recent note titles. Your
  public reverse proxy must return `404` for that exact path; see
  [`deploy/access-caddy.md`](deploy/access-caddy.md).
- **The install CLI only copies files.** It writes `pb_migrations/`,
  `pb_hooks/` and `pb_public/nors/`, never reads or writes `pb_data/`, and
  never talks to the network.

## Reporting a vulnerability

Please do **not** open a public issue for a security problem.

Report it privately in one of these ways:

1. **GitHub Security Advisories** — open a private draft advisory from the
   [Security tab](https://github.com/burakboduroglu/nors/security/advisories/new).
   This is preferred.
2. **Email** — <info@burakboduroglu.com.tr>.

A useful report includes:

- What the issue is and where it lives (file, function, or dependency).
- Steps to reproduce, or a proof of concept.
- The impact you believe it has.
- Any suggested fix, if you have one.

## What to expect

This is a personal project maintained in spare time, so treat these as
intentions rather than guarantees: an acknowledgement within a few days, an
assessment of whether it is reproducible, and a fix in the next release if it
is. You will be credited in the release notes unless you would rather not be.
