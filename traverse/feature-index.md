---
id: feature-index
kind: index
authority: []
mutates: []
observes:
  - runtime-entrypoint
  - config-surface
  - editor-state
  - app-shell
  - tree-navigation
  - file-operations
persists_to: null
depends_on:
  - runtime-entrypoint
  - config-surface
  - editor-state
  - app-shell
  - tree-navigation
  - file-operations
staleness_risks: []
entrypoints:
  - traverse/runtime-entrypoint.md
  - traverse/config-surface.md
  - traverse/editor-state.md
  - traverse/app-shell.md
  - traverse/tree-navigation.md
  - traverse/file-operations.md
---

# Feature Index

## Purpose
Groups the main architectural neighborhoods an agent is likely to care about when changing `krust`.

## Workflow Neighborhoods
- Startup/theme path: [Runtime Entrypoint](runtime-entrypoint.md), [Config Surface](config-surface.md)
- Editing path: [Editor State](editor-state.md), [App Shell](app-shell.md)
- Tree browsing path: [Tree Navigation](tree-navigation.md), [Editor State](editor-state.md), [App Shell](app-shell.md)
- File mutation path: [File Operations](file-operations.md), [Tree Navigation](tree-navigation.md), [App Shell](app-shell.md)

## Links
- [Authority Index](authority-index.md)
- [Mutation Index](mutation-index.md)
