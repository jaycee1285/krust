---
id: runtime-entrypoint
kind: service
authority:
  - config-surface
  - editor-state
  - app-shell
mutates: []
observes: []
persists_to: null
depends_on:
  - config-surface
  - editor-state
  - app-shell
staleness_risks: []
entrypoints:
  - src/main.rs
---

# Runtime Entrypoint

## Purpose
Parses the optional file argument, loads config and theme state before TUI initialization, creates the initial editor state, and enters the r3bl event loop.

## Scope of Touch
Safe to edit when changing:
- CLI argument handling
- theme bootstrap ordering
- app startup wiring

Risky to edit when changing:
- when config is initialized relative to r3bl theme setup
- how initial file-open state is created
- assumptions about the main event loop contract

## Authority Notes
This node is authoritative for startup sequencing only. It does not own editor behavior, tree navigation, or file mutation logic after the app is running.

## Links
- [Config Surface](config-surface.md)
- [Editor State](editor-state.md)
- [App Shell](app-shell.md)
