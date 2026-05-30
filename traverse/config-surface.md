---
id: config-surface
kind: contract
authority: []
mutates: []
observes: []
persists_to:
  - xdg-config-file
depends_on: []
staleness_risks:
  - stale-theme-derivation
  - missing-config-file
entrypoints:
  - src/config.rs
  - config.example.toml
  - config.template.toml
---

# Config Surface

## Purpose
Loads appearance and behavior configuration, including syntax theme, sidebar/editor colors, hidden-file visibility, and symlink-following behavior. It also derives fallback theme colors from system Kitty or GTK configuration.

## Scope of Touch
Safe to edit when changing:
- default values
- config schema
- system-theme fallback parsing

Risky to edit when changing:
- config key names users depend on
- theme bootstrap assumptions
- fallback precedence between local config and system theme sources

## Authority Notes
This node is authoritative for configured appearance and behavior at process start. Runtime UI state may derive from it, but should not silently redefine it.

## Links
- [Runtime Entrypoint](runtime-entrypoint.md)
- [Editor State](editor-state.md)
- [Tree Navigation](tree-navigation.md)
