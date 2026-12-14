# Detect source skills

Resolve explicit paths or names first. When a search is needed, inspect only the relevant roots: the user's chosen location, the shared library (`~/.skills-manager/skills/`), the current host's skill directory or a project-local skill directory. The source and output roots need not be the same.

Read names and descriptions before loading full definitions. Where Bash is available, the optional helper is `bash scripts/candidates.sh --dir "<skills-dir>"` from the fuse root. Verify the selected definitions rather than relying on the listing alone.

Return two distinct, readable definition paths and a destination root. If names collide, paths are missing, or the target is ambiguous, ask about the unresolved choice. Do not install, copy or deploy during discovery.
