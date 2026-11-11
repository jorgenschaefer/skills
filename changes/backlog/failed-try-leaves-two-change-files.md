---
effort: S
value: M
---

# A failed try leaves two change files

`build-change/SKILL.md:46` sends every failure back to `/discover-change`, even a plain bug. There, `discover-change/SKILL.md:34` writes a new change file and does not look for the one already on the branch. With two change files, `build-change` cannot pick "the only one there" (`build-change/SKILL.md:13`), and `accept-change` may delete one and leave the other to be merged into `main`.

From `docs/roadmap.md`, finding 29. No test run has shown it yet.
