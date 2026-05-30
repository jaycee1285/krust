---
id: mutation-index
kind: index
authority: []
mutates: []
observes:
  - app-shell
  - file-operations
persists_to: null
depends_on:
  - app-shell
  - file-operations
staleness_risks: []
entrypoints:
  - traverse/app-shell.md
  - traverse/file-operations.md
---

# Mutation Index

## Purpose
Shows which nodes actually change user-visible or durable state in `krust`.

## Mutation Groups
- In-memory/editor mutation: [App Shell](app-shell.md)
- Durable filesystem mutation: [File Operations](file-operations.md)

## Links
- [Authority Index](authority-index.md)
- [Feature Index](feature-index.md)
