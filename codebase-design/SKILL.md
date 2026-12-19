---
name: codebase-design
description: Compare or redesign module interfaces when callers absorb implementation complexity, changes span unrelated modules, or a dependency is difficult to isolate. Skip routine edits with no interface decision.
---

# Codebase Design

Prefer interfaces that hide real complexity from callers. Keep the project’s domain vocabulary; clarify an ambiguous term instead of renaming it.

- For terminology, module boundaries and dependency examples, see [design notes](references/design-notes.md).
- When restructuring a cluster of dependencies, use [deepening](DEEPENING.md) to evaluate seams and adapters.
- For a genuine design trade-off, use [Design It Twice](DESIGN-IT-TWICE.md). Compare locally unless delegation is authorized and adds value.

Explain which caller obligations change and what complexity moves behind the interface. Respect existing contracts and scope.
