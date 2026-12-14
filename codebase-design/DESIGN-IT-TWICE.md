# Design It Twice

When the user asks for alternatives or there is a material interface trade-off, compare genuinely different designs. The aim is not a fixed number of proposals (Ousterhout, “Design It Twice”).

Describe the caller's constraints, required behavior and [dependency category](DEEPENING.md). Use the project's existing terms and the [design notes](references/design-notes.md) where a distinction matters.

Look for different approaches: simplify the most common call, minimize entry points, accommodate known variation, or isolate a changing dependency with an adapter. Compare locally by default. If delegation is authorized and useful, give each independent brief only the relevant constraints and a distinct design question.

For each serious option, show a call example, the essential contract (including ordering, errors and invariants), hidden implementation, dependency handling and testing consequences. Compare depth, change locality and seam placement. Recommend the best design or a justified hybrid, explaining the decisive trade-off.
