---
effort: M
value: XL
---

# A small change skips review and try

When `design-change` finds no decision that matters, it says "say so in one line and carry on. There is nothing to record: no branch, no change file, no commit" (`design-change/SKILL.md:35`). But `build-change` needs a change file (`build-change/SKILL.md:13`), and the model cannot start it on its own (`disable-model-invocation`). So "carry on" means a plain build in the same session: no fresh review, no `try-change`, and the commits go to `main`. Workflow step 1 in `docs/workflow.md` sends every clear, small change this way. It also conflicts with "Then stop" (`design-change/SKILL.md:87-91`).

The copies of the change file format disagree on the same point. `discover-change/CHANGE_FORMAT.md:29-30` says an empty section says "None.", while `design-change` writes no change file at all when its list is empty. The format and which skill writes which section are also in `design-change/SKILL.md:61-72`, and partly in `review-change` and `accept-change`. The copies are needed, because each skill only sees its own directory.

From `docs/roadmap.md`, findings 14 and 38. In kh-finder, stopping before the build held, but only on the path with a change file.

In eule, a test run showed it (`docs/evidence/2026-11-23-eule.md`, obs 7). The developer gave feedback from using the app and asked "Was können wir direkt lösen?". No skill started. The agent built a new feature straight on `main`: three new columns and a migration, an ADR, and a looser architecture test, with no review and no try. It said: "In der laufenden App habe ich nichts davon angesehen". In the same session it misread a remark as a bug report, and a third commit undid that. Short feedback on a running app starts no skill, and "direkt lösen" reads as a quick fix. Also seen in workout-logbook obs 4 and 5 and kh-finder obs 7.
