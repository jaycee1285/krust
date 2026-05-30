---
id: file-operations
kind: persistence-boundary
authority: []
mutates:
  - filesystem-tree
observes:
  - filesystem-tree
persists_to:
  - filesystem-tree
depends_on: []
staleness_risks:
  - stale-tree-after-mutation
entrypoints:
  - src/tree/file_ops.rs
---

# File Operations

## Purpose
Performs copy, move, rename, and delete operations against the filesystem and models the cut/copy clipboard for tree actions. It is the app's direct disk mutation boundary.

## Scope of Touch
Safe to edit when changing:
- clipboard semantics
- basic file operation wrappers
- error messages

Risky to edit when changing:
- recursive copy/delete behavior
- move/rename assumptions
- synchronization with tree reload after mutation

## Authority Notes
This node is authoritative for whether filesystem mutations are attempted. The actual post-mutation truth lives on disk and must be re-read by tree navigation.

## Links
- [Tree Navigation](tree-navigation.md)
- [App Shell](app-shell.md)
- [Mutation Index](mutation-index.md)
