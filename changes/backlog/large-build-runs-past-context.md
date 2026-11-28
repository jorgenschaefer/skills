---
effort: M
value: L
---

# A large build runs past the context

`build-change` often uses half the context window or more, and once it ran past it. The build should stay under 250k tokens. One idea: `build-change` notices that a change is large and hands sensible parts of it to subagents.

Cutting the change itself into smaller changes is not the way. A change is usually small enough for a night's work, and splitting it further helps nobody when an agent builds it. In drk-barmbek (`docs/evidence/2026-11-13-drk-barmbek.md`, obs 2), splitting a large change into steps went wrong in three ways: the branches were wrong, the agent made design decisions alone while writing the step files, and a step that only changed data could not be tried.

The build runs in one session and has no limit on its size (`build-change/SKILL.md:21-25`). Today only the review is split, one `/review-change` per area (`build-change/SKILL.md:60`).

In eule (`docs/evidence/2026-11-23-eule.md`, obs 13), one build for the whole first part ran past the context. A script edit stopped midway and left a fix half-applied. Only the second review caught it (`e9f65c64`).
