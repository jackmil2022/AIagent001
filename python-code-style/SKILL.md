---
name: python-code-style
description: Apply or review Python naming, imports, formatting, annotations and documentation, or configure linting and type checks. Use for a Python style decision, not unrelated programming tasks.
---

# Python Code Style & Documentation

Follow the repository's Python version, formatter, lint and type-check configuration, CI requirements and local examples. Avoid unrelated reformatting or changing a public name solely for style.

Where no convention exists, prefer descriptive PEP 8 names, absolute imports grouped by origin, public type hints and Google-style docstrings for public APIs. Keep documentation and examples consistent with behavior. For a new project without a policy, the reference uses Ruff, strict mypy and a 120-character line limit; do not retrofit these defaults onto an established project.

See [examples and configurations](references/examples.md) for the relevant tooling, naming, import, docstring, wrapping or project documentation pattern. Verify affected files with the project's configured checks. Changing dependencies, CI or supported Python versions is a separate decision.
