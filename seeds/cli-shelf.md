---
title: CLI shelf
slug: cli-shelf
summary: An example command reference. Replace these placeholders with the commands you actually use.
kind: reference
tags: [cli, example]
status: published
pinned: true
sort: 10
---

# CLI shelf

A place for the commands you reach for and tend to forget. Everything below is
a placeholder: swap the `example-*` names for your own tools.

```mermaid
flowchart LR
    you[You] --> build[example-build]
    you --> check[example-check]
    build --> release[example-release]
    check --> release
```

## Daily commands

| Command | What it does |
|---|---|
| `example-build` | Builds the current project. |
| `example-check` | Runs lint and tests before a release. |
| `example-release` | Publishes the checked build. |

## Maintenance

| Command | What it does | Watch out for |
|---|---|---|
| `example-backup` | Copies application data to backup storage. | Test a restore, not only the backup. |
| `example-logs` | Follows the service log. | Logs may contain private values. |
| `example-cleanup` | Removes old build output. | Run with a dry run first. |
