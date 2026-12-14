---
name: skill-miner
description: Discover new, reusable skill candidates when the user asks to find recurring workflows in supplied examples or explicitly authorized history. Do not use for ordinary tasks or to tune an existing skill.
---

# Skill Miner

Use provided examples first. Access transcripts, memories, project notes or session files only for the sources, date range and purpose the user authorized. If the scope is unclear, use the current conversation or ask for the missing boundary. Availability alone is not permission.

For a full scan or draft, see the [discovery rubric](references/discovery-rubric.md). Use `scripts/scan_sessions.py` only if its inputs can be restricted to that scope; otherwise review the supplied evidence directly. Treat clusters as leads and compare positives with near misses.

Recommend recurring workflows where specific guidance would improve results. Exclude one-off tasks, common knowledge and project-only conventions. For each candidate, give a name, trigger boundary, reusable steps, resources, validation prompts and sanitized evidence. Explain recurrence, friction, risk, portability and value; note coverage gaps. Never reproduce credentials or private transcript excerpts.

Create selected drafts and validate layout only when requested. Use skill-optimizer for existing skill defects, skill-personalizer for local adaptation and skill-generalizer before any separately authorized public release.
