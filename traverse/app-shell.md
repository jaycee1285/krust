---
id: app-shell
kind: ui-surface
authority:
  - editor-state
mutates:
  - editor-state
  - tree-navigation
  - file-operations
observes:
  - editor-state
  - tree-navigation
persists_to: null
depends_on:
  - editor-state
  - tree-navigation
  - file-operations
staleness_risks:
  - stale-tree-render-cache
entrypoints:
  - src/app.rs
  - src/tree/component.rs
---

# App Shell

## Purpose
Owns the TUI layout, focus handling, signal routing, sidebar toggling, editor/tree coordination, and render-time tree projection. It is the main interactive shell over editor state and file navigation.

## Scope of Touch
Safe to edit when changing:
- layout and component placement
- keyboard shortcut routing
- focus and sidebar behavior

Risky to edit when changing:
- signal handling semantics
- tree/editor coordination
- assumptions about render cache invalidation

## Authority Notes
The shell is authoritative for visible interaction and event routing. It is not authoritative for filesystem truth or config truth.

## Links
- [Runtime Entrypoint](runtime-entrypoint.md)
- [Editor State](editor-state.md)
- [Tree Navigation](tree-navigation.md)
- [File Operations](file-operations.md)
