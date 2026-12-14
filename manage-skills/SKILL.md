---
name: manage-skills
description: Use Skills Manager to inspect the shared library, find, install, update, adopt or remove skills, manage tags and presets, or deploy to specified agents and projects. Editing skill content alone does not require a deployment.
---

# Manage Skills

Distinguish library membership, presets, global deployments and project copies. The legacy enabled flag is not proof of deployment. A search or status request is read-only.

For CLI discovery, command arguments, refusal codes and examples, use the relevant section of the [command reference](references/commands.md). Prefer the verified desktop bridge; use PATH only if no bridge was published. On `BRIDGE_BROKEN`, stop and ask the user to reopen Skills Manager. Use `--json` when parsing results.

- Act only on the requested scope, agent and project. Preview bulk removals, tag/preset deletion, adoption, deployment, undeployment and project imports with `--dry-run`; use `check` before updates. Confirm destructive actions and changed scope before applying.
- On `TARGET_CONFLICT`, report the paths and reasons. Preserve existing content and offer adoption, import or a user-approved move. Do not force, delete, or reinstall to bypass a conflict.
- Preserve source links, IDs, tags and preset membership. Verify global deployments with `skills status` and project copies with `projects show`. Report actual changes and skipped or blocked targets.
