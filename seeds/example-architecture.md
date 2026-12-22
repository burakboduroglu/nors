---
title: Example architecture
slug: example-architecture
summary: A sample diagram note showing how source, releases and a running service connect.
kind: diagram
tags: [architecture, example]
status: published
pinned: false
sort: 30
---

# Example architecture

A sample map of how a change travels from source to a running service.

```mermaid
flowchart TB
    source["Source repository"] --> ci["CI<br>lint and build"]
    ci --> package["Package registry"]
    ci --> host["example-host<br>deployed service"]
    host --> verify["Read back live state"]
    package --> verify
    verify --> record["Update the notes"]
```

## Layers

| Layer | Holds | Question it answers |
|---|---|---|
| Source | Code, tests, build config | What should be running? |
| Release | Tags and published packages | What was shipped? |
| Host | Service, data, proxy | What is running now? |

A push or a deploy command is not proof of success. Read the resulting state
back, then record it.
