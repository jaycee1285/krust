---
id: tree-navigation
kind: service
authority: []
mutates: []
observes:
  - filesystem-tree
  - config-surface
persists_to:
  - filesystem-tree
depends_on:
  - config-surface
staleness_risks:
  - stale-flat-list
  - symlink-visibility-mismatch
entrypoints:
  - src/tree/navigation.rs
  - src/tree/tree_node.rs
  - src/tree/search.rs
---

# Tree Navigation

## Purpose
Builds and maintains the visible file tree, expanded/collapsed state, flat-list selection model, and navigation to parent or selected paths. It is the filesystem-facing discovery surface for the editor.

## Scope of Touch
Safe to edit when changing:
- flat-list rebuild logic
- selection movement
- expand/collapse behavior

Risky to edit when changing:
- path-to-index consistency
- symlink and hidden-file handling
- assumptions about visible tree state versus disk state

## Authority Notes
Filesystem contents are the underlying authority. This node is authoritative only for the current navigable projection of that tree.

## Links
- [Config Surface](config-surface.md)
- [Editor State](editor-state.md)
- [App Shell](app-shell.md)
- [File Operations](file-operations.md)
