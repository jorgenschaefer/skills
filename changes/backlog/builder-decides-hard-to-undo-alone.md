---
effort: S
value: L
---

# The builder decides hard-to-undo things alone

When the build meets a decision that is hard to undo and not in the change file, the builder makes it and goes on. The build's report names such decisions (`build-change/SKILL.md:45`), but only after they are built. Nothing tells the builder to stop and go back to `/plan-change` first.

In workout-tracker (`docs/evidence/2026-11-08-workout-tracker.md`, obs 1), the builder decided alone how a training starts and ends. Both reviews read that code and did not list the decision. Later a review of the whole repository proposed a unique index on that rule, and asked about the index, not the rule (`docs/evidence/2026-11-09-workout-tracker.md`). A whole change undid both. The workout logbook showed the same (`docs/evidence/2026-11-05-workout-logbook.md`, obs 5).

The simplest fix is a line in `build-change`: stop and run `/plan-change` when a decision is hard to undo and the change file does not hold it. `plan-change` then needs a few lines on starting in the middle of a build. Such lines were cut once, because nothing started it there.
