---
effort: M
value: M
---

# Split a large system or change into steps

A large system or change has to be built in steps that can each be built and tried. No skill covers the split.

In drk-barmbek (`docs/evidence/2026-11-13-drk-barmbek.md`, observation 2), `design-change` produced one very large change and only noted that it could be built in steps. The developer had to ask for the split. The agent got the branches wrong, and it made four design decisions alone while writing the step files; one contradicted what the developer had said. A step that only changes data could not be tried, so the migration was buried under later steps before the developer could try it.

Left out of the change that added `design-architecture`, which designs the target the steps are built towards but not the steps themselves.
