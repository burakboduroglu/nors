---
title: Example server
slug: example-server
summary: A sample runbook for a small host running a reverse proxy and PocketBase.
kind: runbook
tags: [server, pocketbase, example]
status: published
pinned: true
sort: 20
---

# example-host runbook

`example-host` is a fictional server at `203.0.113.10`, serving
`notes.example.com`. Use this note as a shape for your own runbook.

```mermaid
flowchart LR
    net((internet)) --> edge[Edge<br>TLS and access control]
    edge --> proxy[Reverse proxy]
    proxy --> pb[PocketBase<br>127.0.0.1:8090]
```

## Surfaces

| Path | Purpose | Protection |
|---|---|---|
| `/_/` | PocketBase admin | Access control at the edge |
| `/nors/` | Nors notes | Access control at the edge |
| `/api/nors/summary` | Dashboard widget feed | Loopback only, 404 in public |

## Deploy

1. Build on your workstation.
2. Stage the build, migration and hook files, then copy them to the host.
3. Stop PocketBase, copy the files into place, start it again.
4. Check the service, the loopback response and the public route.

## Recovery

- Back up `pb_data` on a schedule and keep a copy off the host.
- Restore into a scratch directory now and then to prove the backup works.
