---
id: editor-state
kind: store
authority: []
mutates: []
observes:
  - config-surface
  - tree-navigation
persists_to: null
depends_on:
  - config-surface
  - tree-navigation
staleness_risks:
  - dirty-flag-drift
  - stale-tree-selection
entrypoints:
  - src/state.rs
---

# Editor State

## Purpose
Holds the editor buffers, dialog buffers, sidebar visibility, tree render cache, clipboard state, current filename, and dirty flag. It is the in-memory truth the TUI renders and mutates.

## Scope of Touch
Safe to edit when changing:
- local state fields
- buffer initialization
- status bar metadata

Risky to edit when changing:
- dirty tracking
- tree selection and scroll assumptions
- clipboard or dialog state lifetimes

## Authority Notes
This node is authoritative for live editor state. File content on disk and tree navigation are external or adjacent authorities that feed into it.

## Links
- [Runtime Entrypoint](runtime-entrypoint.md)
- [App Shell](app-shell.md)
- [Tree Navigation](tree-navigation.md)
- [Authority Index](authority-index.md)
