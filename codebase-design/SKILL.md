---
name: codebase-design
description: Compare or redesign module interfaces when callers absorb implementation complexity, changes span unrelated modules, or a dependency is difficult to isolate in tests. Skip routine edits with no interface decision.
---

# Codebase Design

Prefer interfaces that hide real complexity and can be tested from the caller’s perspective. Keep the project’s domain vocabulary; clarify an ambiguous term instead of renaming it.

- For terminology, the deletion test and testability examples, see [design notes](references/design-notes.md).
- When restructuring a cluster of dependencies, use [deepening](DEEPENING.md) to evaluate seams, adapters and replacement tests.
- For a genuine design trade-off, use [Design It Twice](DESIGN-IT-TWICE.md). Compare locally unless delegation is authorized and adds value.

Explain which caller obligations change, what complexity moves behind the interface and how to validate behavior. Respect existing contracts and scope.
