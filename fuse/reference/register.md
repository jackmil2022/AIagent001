# Register and validate

After the user approves the preview, recheck the destination and create a new directory exclusively. If the target exists or has changed, stop without overwriting it. Keep both sources intact. Write the approved SKILL.md and only the needed resources, preserving licenses and attribution. Resolve collisions as previewed, update references and verify that copied paths stay within the destination.

Validate the YAML name and description, links and required resources. Where Bash is available, run `bash scripts/validate.sh <path-to-output-SKILL.md>` from the fuse root. Report validation failures or incomplete output rather than claiming a successful installation. Deployment requires separate authorization.

## Optional Gaia integration

Append to `.gaia/fuse-log.json` only when logging is enabled and explicitly authorized. The presence of a directory alone is not consent. Keep only the following fields, using an approved relative output path. Do not push to a registry.

```json
{
  "timestamp": "<ISO8601>",
  "sourceSkills": ["<source-a>", "<source-b>"],
  "fusedSkill": "<chosen-name>",
  "outputPath": "<skills-dir>/<chosen-name>/"
}
```

After a successful append report `Fusion logged to .gaia/fuse-log.json`. Otherwise omit Gaia suggestions.

## Summary

Print the following completion summary:
```
Fused skill created: <chosen-name>
  Source: <source-a> + <source-b>
  Path:   <skills-dir>/<chosen-name>
  Invoke: /<chosen-name>
```
