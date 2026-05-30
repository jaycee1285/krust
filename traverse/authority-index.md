---
id: authority-index
kind: index
authority: []
mutates: []
observes:
  - config-surface
  - editor-state
  - tree-navigation
  - file-operations
persists_to: null
depends_on:
  - config-surface
  - editor-state
  - tree-navigation
  - file-operations
staleness_risks: []
entrypoints:
  - traverse/config-surface.md
  - traverse/editor-state.md
  - traverse/tree-navigation.md
  - traverse/file-operations.md
---

# Authority Index

## Purpose
Groups the main truth surfaces in `krust` so later agents can distinguish config, live editor state, navigable tree projection, and actual disk mutation boundaries.

## Authority Groups
- Startup config truth: [Config Surface](config-surface.md)
- Live editor truth: [Editor State](editor-state.md)
- Tree projection truth: [Tree Navigation](tree-navigation.md)
- Disk mutation boundary: [File Operations](file-operations.md)

## Links
- [Mutation Index](mutation-index.md)
- [Feature Index](feature-index.md)
